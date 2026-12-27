#!/usr/bin/env python3
"""
Render a picture of every STL file in git to docs/thumbnails/, for the gallery page.

Only the new and changed models are rendered: docs/thumbnails/models.json keeps the git blob of each one.
Needs docker and the gounthar/openscad image. Usage: generate-thumbnails.py [number of renders at once]
"""
import json
import os
import subprocess
import sys
from pathlib import Path

IMAGE = os.environ.get('OPENSCAD_DOCKER_IMAGE', 'gounthar/openscad:master')
PROJECT_DIR = Path(__file__).resolve().parent.parent
THUMBNAILS_DIR = PROJECT_DIR / 'docs' / 'thumbnails'
MANIFEST = THUMBNAILS_DIR / 'models.json'
TIMEOUT = 300

# Renders one model. $1: its path, $2: timeout in seconds
WORKER = r'''
scene=$(mktemp --suffix=.scad)
printf 'import("/work/%s");\n' "$1" > "$scene"
mkdir -p "/out/$(dirname "$1")"
timeout "$2" xvfb-run -a openscad --imgsize=600,450 --camera=0,0,0,60,0,25,500 --viewall --autocenter \
  -o "/out/$1.png" "$scene" > /dev/null 2>&1 || { rm -f "/out/$1.png"; echo "failed: $1" >&2; }
'''


def tracked_models():
    """{path: git blob} of the STL files in git"""
    listing = subprocess.run(['git', 'ls-files', '-s', '-z', 'assets'], cwd=PROJECT_DIR, check=True,
                             capture_output=True, text=True).stdout
    models = {}
    for entry in filter(None, listing.split('\0')):
        info, path = entry.split('\t', 1)
        if path.lower().endswith('.stl'):
            models[path] = info.split()[1]
    return models


def main():
    jobs = int(sys.argv[1]) if len(sys.argv) > 1 else 2
    models = tracked_models()
    known = json.loads(MANIFEST.read_text(encoding='utf-8')) if MANIFEST.exists() else {}
    picture = {path: THUMBNAILS_DIR / f'{path}.png' for path in models}
    todo = [path for path in models if known.get(path) != models[path] or not picture[path].exists()]
    THUMBNAILS_DIR.mkdir(exist_ok=True)

    # Pictures of models that are gone
    for stale in set(THUMBNAILS_DIR.rglob('*.png')) - set(picture.values()):
        stale.unlink()
    for path in todo:
        picture[path].unlink(missing_ok=True)

    if todo:
        subprocess.run(['docker', 'run', '--rm', '--init', '-i', '-m', '8g', '--user', f'{os.getuid()}:{os.getgid()}',
                        '-e', 'HOME=/tmp', '-v', f'{PROJECT_DIR}:/work:ro', '-v', f'{THUMBNAILS_DIR}:/out',
                        '--entrypoint', 'xargs', IMAGE, '-0', '-P', str(jobs), '-I{}',
                        'bash', '-c', WORKER, 'worker', '{}', str(TIMEOUT)],
                       input='\0'.join(todo), text=True, check=True)

    done = {path: blob for path, blob in models.items() if picture[path].exists()}
    MANIFEST.write_text(json.dumps(done, indent=1, sort_keys=True) + '\n', encoding='utf-8')
    print(f'{len(todo)} rendered, {len(done)} of {len(models)} models have a picture')
    return 0 if len(done) == len(models) else 1


if __name__ == '__main__':
    sys.exit(main())
