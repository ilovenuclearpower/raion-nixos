{ config, pkgs, ... }:
let
  # Headless HTML -> PNG renderer.
  #
  # google-chrome-stable --headless segfaults on this machine (see the
  # google-chrome package, not the GPU: nixpkgs chromium renders fine and the
  # radv/Vulkan warning shows up on working runs too). Firefox headless is the
  # renderer that both works and lays the page out correctly, so standardise on
  # it.
  #
  # A throwaway profile is required: without --profile, firefox refuses to start
  # whenever the user's normal browser session is already running.
  html2png = pkgs.writeShellScriptBin "html2png" ''
    set -euo pipefail

    if [ $# -lt 2 ]; then
      echo "usage: html2png <url-or-html-file> <output.png> [WIDTHxHEIGHT]" >&2
      exit 2
    fi

    src=$1
    out=$2
    size=''${3:-1280x800}

    case "$src" in
      http://*|https://*|file://*) url=$src ;;
      *) url="file://$(${pkgs.coreutils}/bin/realpath -- "$src")" ;;
    esac

    case "$out" in
      /*) ;;
      *) out="$PWD/$out" ;;
    esac

    profile=$(${pkgs.coreutils}/bin/mktemp -d)
    trap '${pkgs.coreutils}/bin/rm -rf -- "$profile"' EXIT

    ${pkgs.firefox}/bin/firefox \
      --headless \
      --profile "$profile" \
      --window-size="''${size/x/,}" \
      --screenshot "$out" \
      "$url"

    # firefox exits 0 even when it never wrote anything, so check explicitly.
    if [ ! -s "$out" ]; then
      echo "html2png: no screenshot produced at $out" >&2
      exit 1
    fi
  '';
in
{
  home.packages = [ html2png ];
}
