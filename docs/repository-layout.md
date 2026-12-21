# Repository layout

[README](../README.md) · [繁體中文](repository-layout.zh-TW.md)

## Installers

| Script | Purpose |
| --- | --- |
| [debian13-remote-desktop-setup.sh](../scripts/debian13-remote-desktop-setup.sh) | Install a Debian 13 desktop with xrdp or KasmVNC. |
| [ubuntu2604-gnome-rdp-setup.sh](../scripts/ubuntu2604-gnome-rdp-setup.sh) | Set up system-wide GNOME Remote Login on Ubuntu 26.04. |
| [install-browsers.sh](../scripts/install-browsers.sh) | Install the selected web browsers. |
| [install-input-methods.sh](../scripts/install-input-methods.sh) | Install IBus engines and fonts. |

## Documentation and tests

| Path | Contents |
| --- | --- |
| [README.md](../README.md) and [README.zh-TW.md](../README.zh-TW.md) | English and Traditional Chinese installation and usage guides. |
| [docs/](./) | Topic guides. Traditional Chinese files use the `.zh-TW.md` suffix. |
| [docs/plans/](plans/) | Original implementation plans and issue notes. |
| [Makefile](../Makefile) and [tests/run.sh](../tests/run.sh) | Entry points for [development checks](development.md). |
| [tests/lib/sandbox.sh](../tests/lib/sandbox.sh) | Shared test isolation helpers. |
| [tests/regression/](../tests/regression/) | Regression tests for the four installers. |
| [.github/workflows/check.yml](../.github/workflows/check.yml) | Continuous integration on pushes and pull requests. |
| [LICENSE](../LICENSE) | GNU General Public License v3. |
