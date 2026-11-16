
#!/usr/bin/env bash
set -euo pipefail

# Resolve paths relative to this script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="$SCRIPT_DIR"/src/build
cd "$BUILD_DIR"

usage() {
    echo "Usage:"
    echo "  $0 graph [zcu102|zcu104]"
    echo "  $0 build [zcu102|zcu104]"
    exit 1
}

info() {
    printf '\033[1;34m%s\033[0m\n' "$1"
}

error() {
    printf '\033[1;31m%s\033[0m\n' "$1" >&2
    exit 1
}

clean_logs() {
    rm -rf -- "$BUILD_DIR/.Xil"
    find "$BUILD_DIR" -maxdepth 1 -type f \
        \( -name '*.jou' -o -name '*.log' \) -delete
}

# Check arguments
[[ $# -ge 1 && $# -le 2 ]] || usage

MODE="$1"
BOARD="${2:-}"

info "Cleaning all generated projects..."
rm -rf -- "$BUILD_DIR/profile_zcu102" \
          "$BUILD_DIR/profile_zcu104"

clean_logs
info "Cleanup completed."

# Validate board
case "$BOARD" in
    zcu102|zcu104) ;;
    *) usage ;;
esac

# Validate build mode
case "$MODE" in
    graph)
        VIVADO_MODE="gui"
        TCL_MODE="gui"
        ;;
    build)
        VIVADO_MODE="batch"
        TCL_MODE="bitstream"
        ;;
    *) usage ;;
esac

# Check Vivado installation
command -v vivado >/dev/null 2>&1 ||
    error "Vivado not found in PATH."

# Prevent accidental deletion of an existing project
PROJECT_DIR="$SCRIPT_DIR/profile_$BOARD"

if [[ -e "$PROJECT_DIR" ]]; then
    error "Project already exists: $PROJECT_DIR
Run '$0 clean $BOARD' before rebuilding."
fi

info "Building Profiler for $BOARD ($TCL_MODE mode)..."

vivado -mode "$VIVADO_MODE" \
       -source "$BUILD_DIR/build_profile.tcl" \
       -tclargs "$BOARD" "$TCL_MODE"

info "Vivado execution completed."
