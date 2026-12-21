# Input methods

[README](../README.md) · [繁體中文](input-methods.zh-TW.md)

## Install IBus engines on the VM

From the project directory, choose one or more arguments. The script installs IBus, `im-config`, the selected engines and any required fonts.

| Argument | Input method |
| --- | --- |
| `zh-TW` | Traditional Chinese New Zhuyin |
| `zh-CN` | Simplified Chinese Intelligent Pinyin |
| `ja` | Japanese Mozc |
| `ko` | Korean Hangul |
| `vi` | Vietnamese Unikey |
| `cangjie` | Traditional Chinese Cangjie (倉頡) and Quick (速成) |
| `chewing` | Traditional Chinese Chewing (新酷音) |

For example, install New Zhuyin and Chewing together.

```bash
sudo bash scripts/install-input-methods.sh zh-TW chewing
```

## Enable the engines for your desktop account

Save your work before logging out. Run the following steps as the desktop user without sudo. Reconnecting to an existing session will keep its old settings.

### Ubuntu GNOME

1. Log out and sign in again.
2. Open **Settings → Keyboard → Input Sources** and add the engines.
3. Press **Super+Space** to switch input sources.

### Debian xrdp

1. Run `im-config -n ibus` in a desktop terminal.
2. Log out and sign in again.
3. Run `ibus-setup` and add the engines under **Input Method**.

### Debian KasmVNC

KasmVNC bypasses Xsession. Complete the KasmVNC installation first so the installer creates `~/.vnc/xstartup`.

1. Edit `~/.vnc/xstartup` and insert this line immediately before `exec /usr/bin/dbus-launch`.

   ```sh
   export GTK_IM_MODULE=ibus QT_IM_MODULE=ibus XMODIFIERS=@im=ibus
   ```

2. Start a fresh [KasmVNC session](kasmvnc.md). Run `ibus-daemon -drx` in the desktop terminal.
3. Run `ibus-setup` and add the engines under **Input Method**.
4. Add `ibus-daemon -drx` to the desktop's startup applications for future sessions.

Rerunning the KasmVNC installer rewrites the managed startup file. Reapply the export line afterward.
