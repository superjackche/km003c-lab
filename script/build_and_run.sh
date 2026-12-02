#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

mode=${1:-run}
case "$mode" in
    run|--verify|--debug|--logs|--telemetry) ;;
    *) echo "usage: $0 [run|--verify|--debug|--logs|--telemetry]" >&2; exit 2 ;;
esac

binary=${KM003C_MAC_BINARY:-}
if [[ -z "$binary" ]]; then
    export CARGO_PROFILE_RELEASE_STRIP=${CARGO_PROFILE_RELEASE_STRIP:-symbols}
    cargo build --locked --release -p km003c-egui
    binary="${CARGO_TARGET_DIR:-target}/release/km003c-egui"
fi
output=${KM003C_PACKAGE_DIR:-dist}
./script/package_macos.sh "$binary" "$output"
app="$output/KM003C Lab.app"
if [[ "$mode" == --debug ]]; then
    exec lldb -- "$app/Contents/MacOS/KM003CLab"
fi
open "$app"
case "$mode" in
    --verify)
        for ((attempt=0; attempt<15; attempt++)); do
            if pgrep -x KM003CLab >/dev/null; then exit 0; fi
            sleep 1
        done
        echo 'KM003C Lab did not start' >&2
        exit 1
        ;;
    --logs|--telemetry)
        exec log stream --info --predicate 'process == "KM003CLab"'
        ;;
esac
