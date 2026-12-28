#!/usr/bin/env python3
"""
Render the OpenSCAD models that changed since the last time, for the 3D viewer of the gallery page.

Usage: render-models.py <output directory> [--all] [--jobs <n>] [--minutes <n>]

The file state.json of the output directory says which commit it shows, and which models are still to be rendered:
they failed, or the time was over. Without that file, all the models are rendered.

A model also counts as changed when a file that it includes, uses or imports has changed. Each model gives
<path>.scad.stl (binary, about five times smaller than text) and <path>.scad.png in the output directory, and
models.json there lists all of them for the page. The files of models that are gone are removed.
Run it in the gounthar/openscad image, from any directory of the repository.
"""
import argparse
import json
import os
import re
import subprocess
import sys
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

PROJECT_DIR = Path(__file__).resolve().parent.parent
STL_TIMEOUT = 1200
PNG_TIMEOUT = 300
COMMENTS = re.compile(r'/\*.*?\*/|//[^\n]*', re.S)
REFERENCES = re.compile(r'\b(?:include|use)\s*<([^>]+)>|\b(?:import|surface)\s*\(\s*(?:file\s*=\s*)?"([^"]+)"')
# OpenSCAD exports a model without the parts that it cannot find, and calls that a success
BROKEN = re.compile(r"^(ERROR:|WARNING: Can't open (include file|library))", re.M)
# Files with only dimensions, labels or modules, and flat drawings: nothing to show in 3D
NO_MODEL = ('Current top level object is empty', 'Current top level object is not a 3D object')


def git(*arguments):
    return subprocess.run(['git', *arguments], cwd=PROJECT_DIR, check=True, capture_output=True, text=True).stdout


def references(path):
    """Files that a model names itself, as paths in the repository, also those that are gone or that never were there"""
    text = COMMENTS.sub('', (PROJECT_DIR / path).read_text(encoding='utf-8', errors='replace'))
    names = [included or imported for included, imported in REFERENCES.findall(text)]
    return {os.path.normpath(os.path.join(os.path.dirname(path), name.strip())) for name in names}


def needed_files(path, known):
    """The model and everything that it needs, directly or not"""
    needed, waiting = set(), [path]
    while waiting:
        current = waiting.pop()
        if current in needed:
            continue
        needed.add(current)
        if current.lower().endswith('.scad') and (PROJECT_DIR / current).is_file():
            if current not in known:
                known[current] = references(current)
            waiting.extend(known[current])
    return needed


def changed_models(models, since):
    changed = set(filter(None, git('diff', '--name-only', '--no-renames', '-z', since, 'HEAD').split('\0')))
    known = {}
    # A submodule is one changed path, the parent directory of the files that the models use
    return [model for model in models
            if any(name in changed or any(str(parent) in changed for parent in Path(name).parents)
                   for name in needed_files(model, known))]


def models_to_render(models, output):
    try:
        state = json.loads((output / 'state.json').read_text(encoding='utf-8'))
        changed = changed_models(models, state['commit'])
        return [model for model in models if model in changed or model in state['waiting']]
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError):
        return models  # no state yet, or a commit that is not in this clone


def run(command, limit):
    """(exit code, messages) of a command, stopped after the limit in seconds"""
    try:
        done = subprocess.run(['timeout', '-k', '10', str(limit), *command], cwd=PROJECT_DIR, capture_output=True,
                              text=True, errors='replace', check=False)
    except OSError as error:
        return 1, str(error)
    messages = done.stdout + done.stderr
    return done.returncode, f'stopped after {limit} s' if done.returncode == 124 else messages


def render(model, output):
    """'rendered', 'no model' or 'failed', with the messages of OpenSCAD. A failure keeps what is published"""
    start = time.monotonic()
    stl, png = output / f'{model}.stl', output / f'{model}.png'
    stl.parent.mkdir(parents=True, exist_ok=True)
    # In a directory of its own: only a complete file replaces the published one
    with tempfile.TemporaryDirectory() as scratch:
        new_stl, new_png, scene = (Path(scratch) / name for name in ('model.stl', 'model.png', 'scene.scad'))
        code, messages = run(['openscad', '--enable=textmetrics', '--export-format', 'binstl', '-o', str(new_stl), model],
                             STL_TIMEOUT)
        broken = BROKEN.search(messages)
        if not broken and any(text in messages for text in NO_MODEL):
            stl.unlink(missing_ok=True)
            png.unlink(missing_ok=True)
            return model, 'no model', ''
        if broken or code != 0 or not new_stl.exists() or new_stl.stat().st_size <= 84:
            return model, 'failed', messages
        messages_stl = messages
        scene.write_text('import("model.stl");\n', encoding='utf-8')
        code, messages = run(['xvfb-run', '-a', 'openscad', '--imgsize=600,450', '--camera=0,0,0,60,0,25,500',
                              '--viewall', '--autocenter', '-o', str(new_png), str(scene)], PNG_TIMEOUT)
        if code != 0 or not new_png.exists():
            return model, 'failed', messages
        stl.write_bytes(new_stl.read_bytes())
        png.write_bytes(new_png.read_bytes())
    if "Can't open import file" in messages_stl:
        print(f'::warning::{model} is published without a file that it imports and that is not in git', flush=True)
    return model, 'rendered', f'{time.monotonic() - start:.0f} s, {stl.stat().st_size / 1e6:.1f} MB'


def update_list(models, output):
    """Remove the files of models that are gone, and list the others for the page"""
    for path in [*output.rglob('*.scad.stl'), *output.rglob('*.scad.png')]:
        if path.relative_to(output).as_posix()[:-4] not in models:
            path.unlink()
    published = [{'path': model, 'bytes': (output / f'{model}.stl').stat().st_size}
                 for model in models if (output / f'{model}.stl').exists()]
    (output / 'models.json').write_text(json.dumps(published, indent=1) + '\n', encoding='utf-8')
    return len(published)


def main():
    parser = argparse.ArgumentParser(description='Render the models for the 3D viewer of the gallery page')
    parser.add_argument('output', type=Path)
    parser.add_argument('--all', action='store_true', help='render also what did not change')
    parser.add_argument('--jobs', type=int, default=os.cpu_count())
    parser.add_argument('--minutes', type=float, default=90, help='after this time, leave the others for the next run')
    options = parser.parse_args()
    output = options.output.resolve()
    output.mkdir(parents=True, exist_ok=True)

    # Not a directory: the submodule assets/LEGO.scad is one
    models = sorted(name for name in git('ls-files', '-z', 'assets').split('\0')
                    if name.lower().endswith('.scad') and (PROJECT_DIR / name).is_file())
    todo = models if options.all else models_to_render(models, output)
    print(f'{len(todo)} of {len(models)} files to render', flush=True)
    waiting = []
    deadline = time.monotonic() + options.minutes * 60

    def render_in_time(model):
        return render(model, output) if time.monotonic() < deadline else (model, 'waiting', 'for the next run')

    with ThreadPoolExecutor(options.jobs) as pool:
        for model, result, messages in pool.map(render_in_time, todo):
            if result in ('failed', 'waiting'):
                waiting.append(model)
            if result == 'failed':
                print(f'::warning::{model} does not render, its published version stays', flush=True)
                print('\n'.join(f'    {line}' for line in messages.splitlines()[-15:]), flush=True)
            else:
                print(f'{result}: {model} {messages}', flush=True)
    if todo:
        state = {'commit': git('rev-parse', 'HEAD').strip(), 'waiting': waiting}
        (output / 'state.json').write_text(json.dumps(state, indent=1) + '\n', encoding='utf-8')
    print(f'{update_list(models, output)} models published, {len(waiting)} failed or waiting')


if __name__ == '__main__':
    sys.exit(main())
