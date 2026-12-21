# Security and networking

[README](../README.md) · [繁體中文](security.zh-TW.md)

## Limit access before installation

- Use Tailscale, WireGuard or a trusted private LAN. Restrict TCP 3389 (RDP) or TCP 8444 (KasmVNC) to trusted clients with the host firewall and network access controls. Avoid public port forwarding.
- Check every network interface. A rule allowing traffic on `tailscale0` leaves any permissive rules on other interfaces in effect. KasmVNC listens on all IPv4 interfaces.
- The installers leave firewall rules, port forwarding, VPN installation and Linux account creation to the administrator. Keep SSH and the VM console available for recovery.

## Protect credentials and certificates

- Use a non-root desktop account. KasmVNC uses a separate web password. Ubuntu asks for the RDP gateway login before the Linux login at GDM.
- Enter gateway credentials at the interactive prompt. Keep passwords out of command arguments, shell history and automation logs.
- Self-signed TLS certificates can cause client warnings. Verify the certificate before trusting it. The Ubuntu installer reuses its existing certificate and key on subsequent runs.

## Avoid session and port conflicts

On Debian, xrdp and KasmVNC create separate desktops. Use different Linux accounts when running both simultaneously to avoid D-Bus and settings conflicts.

On Ubuntu, GNOME Remote Login and xrdp both default to TCP 3389. The installer stops if xrdp is running. See [Diagnostics](diagnostics.md) to check the listener.
