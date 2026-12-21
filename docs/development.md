# Development and testing

[README](../README.md) · [繁體中文](development.zh-TW.md)

## Run the checks

From the project root on Linux, run the same command as [GitHub Actions](../.github/workflows/check.yml).

```bash
make check
```

The [test runner](../tests/run.sh) checks Bash syntax, help output, version format and invalid arguments for the desktop installers. It then runs every script in [tests/regression](../tests/regression/), including tests for browsers and input methods.

## How the sandbox works

The [sandbox helpers](../tests/lib/sandbox.sh) use a temporary mount namespace. They supply test OS metadata and replace package, account and service commands with stubs. The regression tests run the scripts without installing packages on the host.

The test environment must support `unshare --user --map-root-user --mount` or `sudo -n unshare --mount`. If both fail, run the suite in a Linux VM that supports mount namespaces.

## Verify a desktop login

Use networked Debian 13 and Ubuntu 26.04 VMs for end-to-end checks. Follow the [installation and login instructions](../README.md), launch an application, disconnect and reconnect. Verify that the application is still running. Check any selected browsers and input methods from inside the desktop.

See the [repository layout](repository-layout.md) for source files and the [installer regression notes](plans/20261113_fix-h001-h003/README.md) for the original bug reports.
