#!/bin/bash
# Installs or updates Tika Crazy's Mac apps from their latest GitHub releases.
#
#   curl -fsSL https://raw.githubusercontent.com/tikacrazy/tikacrazy/main/install.sh | bash
#   curl -fsSL https://raw.githubusercontent.com/tikacrazy/tikacrazy/main/install.sh | bash -s -- clipline shotline
#
# With no names it installs all of them. Each app is downloaded from
# https://github.com/tikacrazy/<app>/releases/latest, checked, and copied to /Applications.
# Apps that are running are quit first and opened again afterwards.
# Nothing else is changed, and no password is needed.
set -euo pipefail

ALL_APPS=(taskline menuline crispline clipline shotline fanline pulseline)
INSTALL_DIR="${INSTALL_DIR:-/Applications}"

say()  { printf '%s\n' "$*"; }
fail() { printf '❌ %s\n' "$*" >&2; exit 1; }

[[ "$(uname -s)" == "Darwin" ]] || fail "These apps are for macOS."
major="$(sw_vers -productVersion | cut -d. -f1)"
[[ -w "$INSTALL_DIR" ]] || fail "Can't write to $INSTALL_DIR."

apps=("$@")
(( ${#apps[@]} )) || apps=("${ALL_APPS[@]}")
for a in "${apps[@]}"; do
    [[ " ${ALL_APPS[*]} " == *" $a "* ]] || fail "Unknown app \"$a\". Choose from: ${ALL_APPS[*]}"
done
# The oldest macOS each app runs on (LSMinimumSystemVersion in its Info.plist).
min_macos() {
    case "$1" in
        taskline) echo 12 ;;
        menuline) echo 13 ;;
        *)        echo 14 ;;
    esac
}

wanted=("${apps[@]}")
apps=()
for a in "${wanted[@]}"; do
    Name="$(tr '[:lower:]' '[:upper:]' <<< "${a:0:1}")${a:1}"
    if [[ "$a" == crispline && "$(uname -m)" != "arm64" ]]; then
        say "• Skipping Crispline: it needs an Apple Silicon Mac."
    elif (( major < $(min_macos "$a") )); then
        say "• Skipping $Name: it needs macOS $(min_macos "$a") or later (this Mac has $(sw_vers -productVersion))."
    else
        apps+=("$a")
    fi
done
(( ${#apps[@]} )) || fail "None of these apps run on this Mac."

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

installed=()
for app in "${apps[@]}"; do
    Name="$(tr '[:lower:]' '[:upper:]' <<< "${app:0:1}")${app:1}"
    say ""
    say "• $Name"

    # The latest release's zip, from the GitHub API (no account needed).
    json="$(curl -fsSL -H 'Accept: application/vnd.github+json' \
        "https://api.github.com/repos/tikacrazy/$app/releases/latest")" \
        || fail "Couldn't reach GitHub for $Name. Check the connection and try again."
    url="$(grep -o "\"browser_download_url\": *\"[^\"]*/$Name-[0-9.]*\.zip\"" <<< "$json" \
        | head -1 | sed -E 's/.*"(https[^"]+)"/\1/')"
    [[ "$url" == https://github.com/tikacrazy/$app/releases/download/* ]] \
        || fail "No download found for $Name."
    version="$(sed -E 's/.*-([0-9.]+)\.zip/\1/' <<< "$url")"

    current=""
    if [[ -d "$INSTALL_DIR/$Name.app" ]]; then
        current="$(defaults read "$INSTALL_DIR/$Name.app/Contents/Info" CFBundleShortVersionString 2>/dev/null || true)"
    fi
    if [[ "$current" == "$version" ]]; then
        say "  Already up to date ($version)."
        continue
    fi

    say "  Downloading $version…"
    curl -fsSL "$url" -o "$TMP/$app.zip" || fail "Download of $Name failed."
    mkdir -p "$TMP/$app"
    ditto -xk "$TMP/$app.zip" "$TMP/$app"
    [[ -d "$TMP/$app/$Name.app" ]] || fail "The $Name download doesn't contain $Name.app."
    codesign --verify --deep "$TMP/$app/$Name.app" 2>/dev/null || fail "$Name.app failed its signature check."

    # Quit the copy being replaced, if it is running (not a copy somewhere else).
    exe="$INSTALL_DIR/$Name.app/Contents/MacOS/$Name"
    running=0
    if pgrep -xf "$exe" >/dev/null; then
        running=1
        # A normal quit first, so the app can clean up (Crispline puts displays back).
        osascript -e "tell application (POSIX file \"$INSTALL_DIR/$Name.app\" as text) to quit" >/dev/null 2>&1 || true
        for _ in 1 2 3 4 5 6 7 8 9 10; do pgrep -xf "$exe" >/dev/null || break; sleep 0.5; done
        pkill -TERM -xf "$exe" 2>/dev/null || true
    fi

    rm -rf "$INSTALL_DIR/$Name.app"
    ditto "$TMP/$app/$Name.app" "$INSTALL_DIR/$Name.app"
    # Downloads made with curl aren't quarantined, but remove the flag in case the zip carried it.
    xattr -dr com.apple.quarantine "$INSTALL_DIR/$Name.app" 2>/dev/null || true

    if [[ -n "$current" ]]; then say "  Updated $current → $version."; else say "  Installed $version."; fi
    installed+=("$Name")
    if (( running )); then open "$INSTALL_DIR/$Name.app"; fi
done

say ""
if (( ${#installed[@]} )); then
    say "✅ Done: ${installed[*]} in $INSTALL_DIR."
    say "Open each app once from Applications. Taskline asks for Accessibility access, Clipline asks"
    say "to paste for you, Shotline needs Screen Recording, and Fanline asks for your password only if"
    say "you turn on fan control. Step-by-step help:"
    say "https://github.com/tikacrazy/tikacrazy/blob/main/help/install-mac-apps.md"
else
    say "✅ Everything is up to date."
fi
