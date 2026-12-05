#!/bin/bash
set -e
# generate_indexes.sh - Generate packages.adb for all architectures and feeds
# The signing key lives outside the build tree (../apk-repo, see publish.sh
# there); the router trusts its public half as /etc/apk/keys/icegood.pub.
#   ssh-keygen -p -m PEM -f <key> -N "" -P ""
#   openssl rsa -in <key> -pubout -out icegood.pub

SIGN_KEY="${APK_SIGN_KEY:-$(cd "$(dirname "$0")/.." && pwd)/apk-repo/private/icegood.pem}"
[ -r "$SIGN_KEY" ] || { echo "signing key $SIGN_KEY not readable (set APK_SIGN_KEY)" >&2; exit 1; }

PACKAGES_DIR="${1:-bin}"
echo "Scanning: $PACKAGES_DIR"

find "$PACKAGES_DIR" -maxdepth 4 -type d | while read -r dir; do
    apks=("$dir"/*.apk)
    if [ ! -e "${apks[0]}" ]; then
        echo "  SKIP (no .apk): $dir"
        continue
    fi

    echo "  Indexing (${#apks[@]} packages): $dir"
    ./staging_dir/host/bin/apk mkndx --allow-untrusted --sign-key "$SIGN_KEY" -o "$dir/packages.adb" "${apks[@]}"

    if [ $? -eq 0 ]; then
        echo "  OK: $dir/packages.adb"
    else
        echo "  FAILED: $dir"
    fi
done

echo "Done."