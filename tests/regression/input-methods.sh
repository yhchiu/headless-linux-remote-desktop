#!/usr/bin/env bash
set -Eeuo pipefail
source tests/lib/sandbox.sh
sandbox_reexec_if_needed "$@"
installer=scripts/install-input-methods.sh
sandbox_use_fake_etc <<'OS'
ID=debian
VERSION_ID=13
OS
apt_log=$(mktemp)
trap 'rm -f "$apt_log"' EXIT
export apt_log
apt-get() { echo "$*" >> "$apt_log"; }
export -f apt-get
check_install() {
  local expected=$1
  shift
  : > "$apt_log"
  bash "$installer" "$@"
  [[ $(cat "$apt_log") == $'update\ninstall -y ibus im-config '"$expected" ]]
}

check_install 'fonts-noto-cjk ibus-libzhuyin' zh-TW
check_install 'fonts-noto-cjk ibus-libpinyin' zh-CN
check_install 'fonts-noto-cjk ibus-mozc' ja
check_install 'fonts-noto-cjk ibus-hangul' ko
check_install 'ibus-unikey' vi
check_install 'fonts-noto-cjk ibus-cangjie gir1.2-gsound-1.0' cangjie
check_install 'fonts-noto-cjk ibus-chewing' chewing
check_install 'fonts-noto-cjk ibus-libzhuyin ibus-libpinyin ibus-mozc' zh-TW zh-CN ja
check_install 'fonts-noto-cjk ibus-hangul ibus-unikey ibus-cangjie gir1.2-gsound-1.0 ibus-chewing' ko vi cangjie chewing
: > "$apt_log"
bash "$installer" --help
if bash "$installer" || bash "$installer" ja unknown; then exit 1; fi
[[ ! -s $apt_log ]]
