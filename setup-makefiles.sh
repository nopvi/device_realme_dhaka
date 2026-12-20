#!/usr/bin/env bash
# Regenerate the vendor copy rules from proprietary-files.txt.

set -euo pipefail

DEVICE=RE647C
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$SCRIPT_DIR/../../.."
VENDOR_DIR="$ROOT_DIR/vendor/realme/$DEVICE"
OUT="$VENDOR_DIR/proprietary-files.mk"
LIST="$VENDOR_DIR/proprietary-files.txt"

{
    echo "# Copy rules for $DEVICE"
    echo -n 'PRODUCT_COPY_FILES += '
    first=1
    while read -r entry || [ -n "$entry" ]; do
        case "$entry" in
            ''|'#'*) continue ;;
        esac
        if [ "$first" -eq 0 ]; then
            echo ' \'
            echo -n '    '
        fi
        first=0
        printf '$(LOCAL_PATH)/proprietary/%s:%s' "$entry" "$entry"
    done < "$LIST"
    echo
} > "$OUT"

echo "Wrote $OUT"
