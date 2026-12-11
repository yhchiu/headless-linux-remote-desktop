#!/usr/bin/env bash
set -Eeuo pipefail

usage() {
  echo 'Usage: sudo bash scripts/install-input-methods.sh METHOD [METHOD ...]'
  echo '  zh-TW (New Zhuyin), zh-CN (Intelligent Pinyin), ja (Mozc), ko (Hangul),'
  echo '  vi (Unikey), cangjie (Cangjie and Quick), chewing (Chewing Zhuyin).'
}

if [[ $# == 1 && ( $1 == --help || $1 == -h ) ]]; then
  usage
  exit 0
fi
if (( $# == 0 )); then
  usage >&2
  exit 2
fi
fonts=()
engines=()
for method in "$@"; do
  case "$method" in
    zh-TW) engines+=(ibus-libzhuyin) ;;
    zh-CN) engines+=(ibus-libpinyin) ;;
    ja)    engines+=(ibus-mozc) ;;
    ko)      engines+=(ibus-hangul) ;;
    vi)      engines+=(ibus-unikey) ;;
    cangjie) engines+=(ibus-cangjie gir1.2-gsound-1.0) ;;
    chewing) engines+=(ibus-chewing) ;;
    *) echo "Unknown input method: $method" >&2; usage >&2; exit 2 ;;
  esac
  if [[ $method != vi ]]; then
    fonts=(fonts-noto-cjk)
  fi
done

source /etc/os-release
case "$ID/$VERSION_ID" in
  debian/13|ubuntu/26.04) ;;
  *) echo 'Requires Debian 13 or Ubuntu 26.04.' >&2; exit 1 ;;
esac
if (( EUID != 0 )); then
  echo 'Run the installer with sudo.' >&2
  exit 1
fi

apt-get update
apt-get install -y ibus im-config "${fonts[@]}" "${engines[@]}"
echo 'Start a fresh desktop session and add the installed engines in GNOME Keyboard settings or ibus-setup. See README.md for X11 setup.'
