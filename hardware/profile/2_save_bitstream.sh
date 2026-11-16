
#!/usr/bin/env bash
set -euo pipefail

# Resolve script location
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="$SCRIPT_DIR"/src/build

# Check arguments
if [[ $# -lt 1 || $# -gt 2 ]]; then
    echo "Usage: $0 [zcu102|zcu104] [output_name.bit]"
    exit 1
fi

BOARD="$1"
OUTPUT_NAME="${2:-profile.bit}"

case "$BOARD" in
    zcu102|zcu104) ;;
    *)
        echo "ERROR: Unsupported board: $BOARD"
        exit 1
        ;;
esac

# Validate output filename
if [[ "$OUTPUT_NAME" == */* ]]; then
    echo "ERROR: Output name must be a filename."
    exit 1
fi

# Locate generated bitstream independently of project name
PROJECT_DIR="$BUILD_DIR/profile_$BOARD"

shopt -s nullglob
BITSTREAMS=("$PROJECT_DIR"/*.runs/impl_1/*.bit)

if [[ ${#BITSTREAMS[@]} -ne 1 ]]; then
    echo "ERROR: Expected one bitstream in $PROJECT_DIR"
    echo "Found: ${#BITSTREAMS[@]}"
    exit 1
fi

BITSTREAM="${BITSTREAMS[0]}"

# Artifact destinations
SW_ARTIFACTS="$SCRIPT_DIR/../../software/artifacts/bitstreams"

# Copy bitstream
cp "$BITSTREAM" "$SW_ARTIFACTS/$OUTPUT_NAME"

echo "Bitstream exported successfully:"
echo "  Source: $BITSTREAM"
echo "  Artifacts: $SW_ARTIFACTS/$OUTPUT_NAME"
