#!/usr/bin/env bash
# Copy proprietary files from an unpacked firmware dump into the vendor tree.

set -euo pipefail

DEVICE=RE647C
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$SCRIPT_DIR/../../.."
VENDOR_DIR="$ROOT_DIR/vendor/realme/$DEVICE"
DUMP=${1:-$ROOT_DIR/fw_dump/mounted}
LIST="$VENDOR_DIR/proprietary-files.txt"
DEST="$VENDOR_DIR/proprietary"

mkdir -p "$DEST"
while read -r entry || [ -n "$entry" ]; do
    case "$entry" in
        ''|'#'*) continue ;;
    esac
    partition=${entry%%/*}
    rel=${entry#*/}
    src="$DUMP/${partition}_a/$rel"
    if [ ! -f "$src" ]; then
        echo "Missing $src" >&2
        exit 1
    fi
    mkdir -p "$DEST/$(dirname "$entry")"
    cp -f "$src" "$DEST/$entry"
done < "$LIST"

echo "Copied $(wc -l < "$LIST") files to $DEST"
