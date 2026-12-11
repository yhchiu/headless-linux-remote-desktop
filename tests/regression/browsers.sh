#!/usr/bin/env bash
set -Eeuo pipefail
source tests/lib/sandbox.sh
sandbox_reexec_if_needed "$@"
sandbox_use_fake_etc <<'OS'
ID=debian
VERSION_ID=13
OS
installer=scripts/install-browsers.sh
log=$(mktemp)
trap 'rm -f "$log"' EXIT
export log arch=amd64
dpkg() { [[ $1 == --print-architecture ]] && echo "$arch"; }
apt-get() {
  local arg
  printf 'apt-get' >> "$log"
  for arg in "$@"; do
    if [[ $arg == /*.deb ]]; then
      [[ -s $arg ]] || return 1
      arg=${arg##*/}
    fi
    printf ' %s' "$arg" >> "$log"
  done
  echo >> "$log"
}
snap() { echo "snap $*" >> "$log"; }
curl() {
  local output
  while [[ $1 != --output ]]; do shift; done
  output=$2
  [[ $3 == "https://dl.google.com/linux/direct/${output##*/}" ]] || return 1
  echo 'mock deb' > "$output"
}
export -f dpkg apt-get snap curl

bash "$installer" chromium firefox
[[ $(cat "$log") == $'apt-get update\napt-get install -y chromium firefox-esr' ]]
for arch in amd64 arm64; do
  : > "$log"
  bash "$installer" chrome
  [[ $(cat "$log") == $'apt-get update\napt-get install -y ca-certificates curl\napt-get install -y google-chrome-stable_current_'"$arch.deb" ]]
done
printf 'ID=ubuntu\nVERSION_ID=26.04\n' > /etc/os-release
: > "$log"
bash "$installer" chrome chromium firefox
[[ $(cat "$log") == $'apt-get update\napt-get install -y ca-certificates curl\napt-get install -y google-chrome-stable_current_arm64.deb snapd\nsnap install chromium\nsnap install firefox' ]]

: > "$log"
arch=i386
bash "$installer" --help
if bash "$installer" || bash "$installer" chromium chrome || bash "$installer" firefox typo; then exit 1; fi
printf 'ID=ubuntu\nVERSION_ID=24.04\n' > /etc/os-release
if bash "$installer" chromium; then exit 1; fi
[[ ! -s $log ]]
