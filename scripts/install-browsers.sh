#!/usr/bin/env bash
set -Eeuo pipefail

usage() {
  echo 'Usage: sudo bash scripts/install-browsers.sh BROWSER [BROWSER ...]'
  echo 'Choose one or more browsers: chrome, chromium, firefox.'
}

if [[ $# == 1 && ( $1 == --help || $1 == -h ) ]]; then
  usage
  exit 0
fi
if (( $# == 0 )); then
  usage >&2
  exit 2
fi

source /etc/os-release
case "$ID/$VERSION_ID" in
  debian/13|ubuntu/26.04) ;;
  *) echo 'Requires Debian 13 or Ubuntu 26.04.' >&2; exit 1 ;;
esac

chrome_arch=''
apt_packages=()
snaps=()
for browser in "$@"; do
  case "$browser" in
    chrome)
      chrome_arch=$(dpkg --print-architecture)
      case "$chrome_arch" in
        amd64|arm64) ;;
        *) echo "Chrome requires amd64 or arm64 (found $chrome_arch)." >&2; exit 1 ;;
      esac
      ;;
    chromium|firefox)
      if [[ $ID == ubuntu ]]; then
        snaps+=("$browser")
      elif [[ $browser == firefox ]]; then
        apt_packages+=(firefox-esr)
      else
        apt_packages+=(chromium)
      fi
      ;;
    *) echo "Unknown browser: $browser" >&2; usage >&2; exit 2 ;;
  esac
done

if (( EUID != 0 )); then
  echo 'Run the installer with sudo.' >&2
  exit 1
fi

apt-get update
if [[ -n $chrome_arch ]]; then
  apt-get install -y ca-certificates curl
  download_dir=$(mktemp -d)
  trap 'rm -rf -- "$download_dir"' EXIT
  deb="google-chrome-stable_current_${chrome_arch}.deb"
  curl --fail --show-error --silent --location --proto '=https' \
    --output "$download_dir/$deb" "https://dl.google.com/linux/direct/$deb"
  apt_packages+=("$download_dir/$deb")
fi
if (( ${#snaps[@]} )); then
  apt_packages+=(snapd)
fi
apt-get install -y "${apt_packages[@]}"
for browser in "${snaps[@]}"; do
  snap install "$browser"
done
