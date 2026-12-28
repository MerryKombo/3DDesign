#!/bin/bash -ex
# NOTE: Token-sensitive commands in helper scripts are now wrapped
# with set +x / set -x guards to prevent exposure in logs.
# See issue #50 for details.

# The workflow starts this file with "bash", which ignores the options of the first line
set -ex

echo "Starting the generate-binaries.sh script"

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Helper function to log with timestamp
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*"
}

# Call helper scripts with full paths
# set -e ensures the script exits on any error
log "Creating branch..."
bash "${SCRIPT_DIR}/create-branch.sh"

log "Rendering the models..."
bash "${SCRIPT_DIR}/render-all.sh"

log "Filtering binaries..."
bash "${SCRIPT_DIR}/keep-only-binaries.sh"

log "Pushing to repository..."
bash "${SCRIPT_DIR}/push-to-repo.sh"

log "Ending the generate-binaries.sh script"
