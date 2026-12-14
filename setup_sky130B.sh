#!/usr/bin/env bash
# Setup (build from source & install via Ciel) Sky130B PDK without sudo and export PDK environment paths.
# Usage:
#   source setup_sky130B.sh              (recommended: builds/installs if missing and exports paths into current shell)
#   ./setup_sky130B.sh                   (builds/installs/verifies PDK; run 'source .designinit_sky130B' afterward)
# Optional env vars:
#   SKY130B_PDK_ROOT=<dir>               (default: $HOME/.ciel)
#   SKY130_VERSION=<hash>                (default: latest version from 'ciel ls-remote --pdk sky130B')
#   CIEL_MODE=build|enable               (default: build; 'build' runs 'ciel build' before 'ciel enable')
#   CIEL_JOBS=<N>                        (parallel jobs when building via Ciel, default: nproc)
#   CIEL_KEEP_BUILD_ARTIFACTS=0|1        (default: 0, clears intermediate build artifacts after build)

_is_sourced=0
if (return 0 2>/dev/null); then
    _is_sourced=1
fi

_orig_dir="$(pwd)"

_exit_or_return() {
    local code="${1:-0}"
    cd "${_orig_dir}" >/dev/null 2>&1 || true
    if [ "${_is_sourced}" -eq 1 ]; then
        return "${code}"
    else
        exit "${code}"
    fi
}

_script_path="${BASH_SOURCE[0]:-$0}"
REPO_ROOT="$(cd "$(dirname "${_script_path}")" && pwd)"

PDK_ROOT="${SKY130B_PDK_ROOT:-$HOME/.ciel}"
SKY130B_DIR="${PDK_ROOT}/sky130B"
DESIGNINIT_FILE="${REPO_ROOT}/.designinit_sky130B"
CIEL_MODE="${CIEL_MODE:-build}"
CIEL_JOBS="${CIEL_JOBS:-$(nproc 2>/dev/null || echo 1)}"
CIEL_KEEP_BUILD_ARTIFACTS="${CIEL_KEEP_BUILD_ARTIFACTS:-0}"

if [ ! -f "${DESIGNINIT_FILE}" ]; then
    echo "Error: ${DESIGNINIT_FILE} not found." >&2
    _exit_or_return 1 || return 1
fi

if ! command -v ciel >/dev/null 2>&1; then
    echo "Error: 'ciel' command not found in PATH." >&2
    _exit_or_return 1 || return 1
fi

if [ -d "${SKY130B_DIR}/libs.tech" ]; then
    echo "Sky130B PDK found at ${SKY130B_DIR}. Exporting directory paths..."
    # shellcheck source=/dev/null
    source "${DESIGNINIT_FILE}" || { _exit_or_return 1 || return 1; }
else
    echo "Sky130B PDK not found at ${SKY130B_DIR}. Setting up via Ciel (no sudo)..."
    mkdir -p "${PDK_ROOT}" || {
        echo "Error: Cannot create PDK root directory ${PDK_ROOT}." >&2
        _exit_or_return 1 || return 1
    }

    if [ -z "${SKY130_VERSION:-}" ]; then
        echo "Fetching latest Sky130B version from Ciel..."
        SKY130_VERSION="$(ciel ls-remote --pdk sky130B | head -n 1)"
    fi

    if [ -z "${SKY130_VERSION}" ]; then
        echo "Error: Failed to resolve Sky130B version from Ciel." >&2
        _exit_or_return 1 || return 1
    fi

    echo "Using Sky130B version: ${SKY130_VERSION}"

    if [ "${CIEL_MODE}" = "build" ]; then
        _artifact_flag="--clear-build-artifacts"
        if [ "${CIEL_KEEP_BUILD_ARTIFACTS}" = "1" ]; then
            _artifact_flag="--keep-build-artifacts"
        fi
        echo "Building Sky130B from source via Ciel into ${PDK_ROOT} (jobs=${CIEL_JOBS}, ${_artifact_flag})..."
        ciel build --pdk-root "${PDK_ROOT}" --pdk sky130B --jobs "${CIEL_JOBS}" "${_artifact_flag}" "${SKY130_VERSION}" || {
            echo "Error: ciel build failed." >&2
            _exit_or_return 1 || return 1
        }
    fi

    echo "Enabling Sky130B via Ciel at ${PDK_ROOT}..."
    ciel enable --pdk-root "${PDK_ROOT}" --pdk sky130B "${SKY130_VERSION}" || {
        echo "Error: ciel enable failed." >&2
        _exit_or_return 1 || return 1
    }

    if [ ! -d "${SKY130B_DIR}/libs.tech" ]; then
        echo "Error: Sky130B directory ${SKY130B_DIR}/libs.tech was not created." >&2
        _exit_or_return 1 || return 1
    fi

    echo "Sky130B installation complete. Exporting directory paths..."
    # shellcheck source=/dev/null
    source "${DESIGNINIT_FILE}" || { _exit_or_return 1 || return 1; }
fi

echo "Sky130B environment configured:"
echo "  PDK_ROOT=${PDK_ROOT}"
echo "  PDK=${PDK}"
echo "  PDKPATH=${PDKPATH}"
echo "  STD_CELL_LIBRARY=${STD_CELL_LIBRARY}"
echo "  SPICE_USERINIT_DIR=${SPICE_USERINIT_DIR}"
echo "  KLAYOUT_PATH=${KLAYOUT_PATH}"

if [ "${_is_sourced}" -eq 0 ]; then
    echo ""
    echo "Note: Run 'source .designinit_sky130B' (or 'source setup_sky130B.sh') in your shell to keep the exported variables active."
fi

_exit_or_return 0 || return 0
