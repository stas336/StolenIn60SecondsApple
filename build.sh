#!/bin/sh
set -eu

usage() {
    cat <<'EOF'
Usage: ./build.sh <command> [options]

  ipa [--iphone] [--unsigned]              Build an iPad or iPhone IPA
  mac                                      Build the Apple Silicon Mac ZIP
  test [--audio]                           Run the regression tests
  verify-ipa [--iphone] [path/to/ipa]       Verify an unsigned device IPA
  packages [output-directory]              Build and verify all release packages

Set DEVELOPMENT_TEAM or BUNDLE_ID to override Xcode's IPA signing settings.
EOF
}

usage_error() {
    usage >&2
    exit 2
}

fail() {
    printf '%s\n' "$1" >&2
    exit 1
}

invocation_dir="$PWD"
CDPATH= cd "$(dirname "$0")"
repo_root="$PWD"
app_name='Stolen in 60 Seconds'
package_name=Stolen-in-60-Seconds
ipa_dir="$repo_root/.build/ipa"
mac_dir="$repo_root/.build/mac"
mac_package="$package_name-macOS-arm64.zip"

make_work_dir() {
    mkdir -p "$1"
    work_dir=$(mktemp -d "$1/work.XXXXXXXX")
    trap 'rm -rf "$work_dir"' 0
    trap 'exit 1' HUP INT TERM
}

verify_binary() {
    executable="$1"
    platform="$2"
    architectures=$(xcrun lipo -archs "$executable")
    [ "$architectures" = arm64 ] || fail "Expected an arm64 app binary, got: $architectures"
    build_info=$(xcrun vtool -show-build "$executable")
    printf '%s\n' "$build_info" | awk -v platform="$platform" '
        $1 == "platform" && $2 == platform { found = 1 }
        END { exit !found }
    ' || fail "Expected an executable for $platform."
}

build_ipa() (
    unsigned=no
    scheme="$app_name"
    device=iPad
    for option in "$@"; do
        case "$option" in
            --iphone) scheme="$app_name iPhone"; device=iPhone ;;
            --unsigned) unsigned=yes ;;
            --help | -h) usage; exit 0 ;;
            *) usage_error ;;
        esac
    done

    output_dir="$ipa_dir"
    if [ "$unsigned" = yes ]; then
        output_dir="$ipa_dir/unsigned"
    fi
    make_work_dir "$output_dir"
    archive="$work_dir/$app_name.xcarchive"

    set -- -project Game.xcodeproj -scheme "$scheme" -configuration Release \
        -destination 'generic/platform=iOS' -derivedDataPath "$work_dir/DerivedData" \
        -archivePath "$archive"
    if [ -n "${BUNDLE_ID:-}" ]; then
        set -- "$@" "PRODUCT_BUNDLE_IDENTIFIER=$BUNDLE_ID"
    fi
    if [ "$unsigned" = yes ]; then
        set -- "$@" CODE_SIGNING_ALLOWED=NO
    elif [ -n "${DEVELOPMENT_TEAM:-}" ]; then
        set -- "$@" "DEVELOPMENT_TEAM=$DEVELOPMENT_TEAM"
    fi
    xcodebuild "$@" archive

    ipa="$package_name-$device.ipa"
    if [ "$unsigned" = yes ]; then
        /usr/bin/ditto "$archive/Products/Applications/$app_name.app" "$work_dir/Payload/$app_name.app"
        /usr/bin/ditto -c -k --norsrc --keepParent "$work_dir/Payload" "$work_dir/$ipa"
    else
        cat > "$work_dir/ExportOptions.plist" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>destination</key>
    <string>export</string>
    <key>method</key>
    <string>debugging</string>
</dict>
</plist>
EOF
        xcodebuild -exportArchive -archivePath "$archive" \
            -exportOptionsPlist "$work_dir/ExportOptions.plist" -exportPath "$work_dir/export"
        set -- "$work_dir/export/"*.ipa
        [ "$#" -eq 1 ] && [ -f "$1" ] || fail 'Expected one exported IPA.'
        mv "$1" "$work_dir/$ipa"
    fi

    mv -f "$work_dir/$ipa" "$output_dir/$ipa"
    printf 'IPA written to %s\n' "$output_dir/$ipa"
)

build_mac() (
    [ "$#" -eq 0 ] || usage_error
    make_work_dir "$mac_dir"
    xcodebuild -project Game.xcodeproj -scheme "$app_name Mac" -configuration Release \
        -destination 'generic/platform=macOS,variant=Mac Catalyst' -derivedDataPath "$work_dir/DerivedData" \
        CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- DEVELOPMENT_TEAM= build

    app="$work_dir/DerivedData/Build/Products/Release-maccatalyst/$app_name.app"
    verify_binary "$app/Contents/MacOS/$app_name" MACCATALYST
    diff -qr App/dat "$app/Contents/Resources/dat"
    /usr/bin/codesign --verify --deep --strict "$app"

    /usr/bin/ditto -c -k --keepParent "$app" "$work_dir/$mac_package"
    unzip -tq "$work_dir/$mac_package"
    mv -f "$work_dir/$mac_package" "$mac_dir/$mac_package"
    printf 'Mac app ZIP written to %s\n' "$mac_dir/$mac_package"
)

run_tests() (
    case "$#:${1:-}" in
        0: | 1:--audio) ;;
        *) usage_error ;;
    esac

    tests_dir="$repo_root/.build/tests"
    make_work_dir "$tests_dir"
    xcrun swiftc -swift-version 6 -parse-as-library \
        -module-cache-path "$tests_dir/ModuleCache" \
        App/Runtime.swift App/Graphics.swift App/GameServices.swift App/Game.swift App/Gameplay/*.swift \
        Tests/*.swift -o "$work_dir/replay"
    "$work_dir/replay" "$@"
)

verify_ipa() (
    device=iPad
    family=2
    if [ "${1:-}" = --iphone ]; then
        device=iPhone
        family=1
        shift
    fi
    [ "$#" -le 1 ] || usage_error
    ipa=${1:-"$ipa_dir/unsigned/$package_name-$device.ipa"}
    case "$ipa" in
        /*) ;;
        *) ipa="$invocation_dir/$ipa" ;;
    esac
    [ -f "$ipa" ] || fail "IPA not found: $ipa"

    make_work_dir "${TMPDIR:-/tmp}"
    unzip -tq "$ipa"
    unzip -q "$ipa" -d "$work_dir"
    app="$work_dir/Payload/$app_name.app"
    executable="$app/$app_name"
    [ -f "$app/Info.plist" ] && [ -f "$executable" ] && [ -x "$executable" ] ||
        fail "Expected Payload/$app_name.app with its executable and Info.plist."
    display_name=$(plutil -extract CFBundleDisplayName raw -o - "$app/Info.plist")
    [ "$display_name" = "$app_name" ] || fail "Expected app display name $app_name, got: $display_name"

    verify_binary "$executable" IOS
    device_family=$(plutil -extract UIDeviceFamily json -o - "$app/Info.plist")
    [ "$device_family" = "[$family]" ] || fail "Expected UIDeviceFamily [$family] for $device, got: $device_family"

    load_commands=$(xcrun otool -l "$executable")
    if [ -e "$app/_CodeSignature" ] || [ -e "$app/embedded.mobileprovision" ] ||
        printf '%s\n' "$load_commands" | grep -q '^[[:space:]]*cmd LC_CODE_SIGNATURE$'; then
        fail 'Expected an unsigned app without a provisioning profile.'
    fi

    diff -qr App/dat "$app/dat"
    printf 'Verified unsigned %s IPA: %s\n' "$device" "$ipa"
)

build_packages() (
    [ "$#" -le 1 ] || usage_error
    output_dir=${1:-"$repo_root/.build/release"}
    case "$output_dir" in
        /*) ;;
        *) output_dir="$invocation_dir/$output_dir" ;;
    esac

    build_ipa --unsigned
    verify_ipa
    build_ipa --iphone --unsigned
    verify_ipa --iphone
    build_mac

    mkdir -p "$output_dir"
    cp "$ipa_dir/unsigned/$package_name-iPad.ipa" \
        "$ipa_dir/unsigned/$package_name-iPhone.ipa" \
        "$mac_dir/$mac_package" "$output_dir/"
    printf 'Release packages written to %s\n' "$output_dir"
)

case "${1:-}" in
    ipa) shift; build_ipa "$@" ;;
    mac) shift; build_mac "$@" ;;
    test) shift; run_tests "$@" ;;
    verify-ipa) shift; verify_ipa "$@" ;;
    packages) shift; build_packages "$@" ;;
    --help | -h) usage ;;
    *) usage_error ;;
esac
