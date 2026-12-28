#!/bin/bash
# Renders every .scad file under a directory to <file>.png and <file>.stl, several at a time.
# Usage: render-all.sh [directory]    JOBS=<n> sets how many at a time (default: number of CPUs)
# A model that fails or takes too long is reported, and the others go on.
set -euo pipefail

ROOT="${1:-.}"
JOBS="${JOBS:-$(nproc)}"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*"
}

# $1: PNG or STL, $2: timeout in seconds, $3: model
render() {
    local type=$1 limit=$2 file=$3 output="$3.${1,,}" partial="$3.partial.${1,,}" messages start=$SECONDS code=0
    local command=(openscad)
    if [ "$type" = PNG ]; then
        command=(xvfb-run -a openscad "--imgsize=1920,1080")
    fi
    # Left by an interrupted run: it must not pass for the result of this one
    rm -f "$partial"
    messages=$(timeout "$limit" "${command[@]}" -o "$partial" "$file" 2>&1) || code=$?
    if [ "$code" = 0 ] && [ ! -s "$partial" ]; then
        code=1 messages="ERROR: openscad wrote no file"
    fi
    # Only a complete file gets the final name
    if [ "$code" = 0 ]; then mv "$partial" "$output" || code=1; else rm -f "$partial"; fi

    # One printf per model, so that the messages of two models do not mix
    case $code in
        0) log "✓ $type completed in $((SECONDS - start))s: $file ($(stat -c%s "$output") bytes)" ;;
        124) log "⏱ $type TIMEOUT after ${limit}s: $file" ;;
        *) printf '%s\n%s\n' "$(log "✗ $type failed after $((SECONDS - start))s: $file")" \
            "$(sed 's/^/    /' <<< "$messages")" ;;
    esac
}
export -f log render

# The submodules are libraries, not models of this repository
render_all() {
    log "Starting $1 generation, $JOBS at a time, ${2}s timeout"
    find "$ROOT" \( -name .git -o -path '*assets/LEGO.scad' -o -path '*assets/Round-Anything' \
        -o -name vendor -o -name node_modules -o -name third_party \) -prune \
        -o -type f -iname '*.scad' -print0 |
        xargs -0 -r -P "$JOBS" -I{} bash -c 'render "$@"' render "$1" "$2" {}
}

render_all PNG 180
render_all STL 300
log "Rendering finished in ${SECONDS}s"
