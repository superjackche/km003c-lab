#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

binary=${1:?usage: package_macos.sh BINARY [OUTPUT_DIRECTORY]}
output=${2:-dist}
version=$(cat VERSION)
app="$output/KM003C Lab.app"
contents="$app/Contents"

if [[ $(uname -s) != Darwin ]]; then
    echo 'macOS packaging requires a Mac' >&2
    exit 1
fi
arch=$(lipo -archs "$binary")
case "$arch" in
    arm64|x86_64) ;;
    'x86_64 arm64'|'arm64 x86_64') arch=universal ;;
    *) printf 'Unsupported binary architecture: %s\n' "$arch" >&2; exit 1 ;;
esac

mkdir -p "$contents/MacOS" "$contents/Resources"
install -m 755 "$binary" "$contents/MacOS/KM003CLab"
for license in LICENSE-MIT LICENSE-APACHE; do
    install -m 644 "$license" "$contents/Resources/$license"
done
install -m 644 assets/fonts/OFL.txt "$contents/Resources/FONT-LICENSE.txt"
cat >"$contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "https://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
    <key>CFBundleExecutable</key><string>KM003CLab</string>
    <key>CFBundleIdentifier</key><string>com.wenhaoche.km003clab</string>
    <key>CFBundleName</key><string>KM003C Lab</string>
    <key>CFBundleDisplayName</key><string>KM003C Lab</string>
    <key>CFBundlePackageType</key><string>APPL</string>
    <key>CFBundleShortVersionString</key><string>$version</string>
    <key>CFBundleVersion</key><string>$version</string>
    <key>LSMinimumSystemVersion</key><string>11.0</string>
    <key>NSHighResolutionCapable</key><true/>
    <key>NSPrincipalClass</key><string>NSApplication</string>
</dict></plist>
PLIST
plutil -lint "$contents/Info.plist"
identity=${KM003C_SIGN_IDENTITY:--}
if [[ "$identity" == - ]]; then
    codesign --force --sign - "$app"
else
    codesign --force --options runtime --timestamp --sign "$identity" "$app"
fi
codesign --verify --strict "$app"

archive="KM003C-Lab-${version}-macOS-${arch}.zip"
ditto -c -k --sequesterRsrc --keepParent "$app" "$output/$archive"
(cd "$output" && shasum -a 256 "$archive" > "$archive.sha256")
printf '%s\n' "$output/$archive"
