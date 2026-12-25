# ma-switch

Most ports follow the system's light and dark by themselves. A few apps take one fixed theme and cannot. `ma-switch` covers those: when the system changes, it puts the matching flavor in place, Byakuroku by day and Kuromurasaki by night.

| App | Follows the system by itself | With ma-switch |
| --- | --- | --- |
| Neovim, Zed, Xcode, fish, opencode, Ghostty | yes | not needed |
| Claude Code | no | yes, in a running session |
| Codex CLI | no | yes, from the next launch |
| Google Chrome | no | no; a Chrome theme cannot be changed from outside |

## How it works

For each app, `ma-switch` keeps one extra theme file beside the two flavors, named `ma-no-iro`, and overwrites it with the flavor for the current appearance. You pick that theme in the app once. After that only the file changes, and no setting is edited.

It is a shell script, so there is nothing to install: `ma-switch` for macOS and Linux (POSIX `sh`), and `ma-switch.ps1` for Windows (the PowerShell that ships with Windows). A run copies at most a few small files and exits.

It only touches an app where both flavor files are already installed.

```sh
ma-switch              # follow the system appearance
ma-switch light        # Byakuroku
ma-switch dark         # Kuromurasaki
ma-switch status       # show what it would touch, change nothing
```

## Set it up

1. Install the ports you use (their `INSTALL.md` files), so both flavor files are in place.
2. Run `switch/ma-switch` once. It creates the `ma-no-iro` theme files.
3. Pick that theme in each app:
   - **Claude Code**: `/theme`, then **Ma no Iro**.
   - **Codex CLI**: `/theme`, then `ma-no-iro`; or set `theme = "ma-no-iro"` under `[tui]` in `~/.codex/config.toml`.
4. Have something call it when the appearance changes, as below.

What calls it differs by system, because only macOS has a built-in way to run a command on a change.

### macOS: built in

```sh
switch/ma-switch install
```

This adds a launchd agent, `~/Library/LaunchAgents/ma-no-iro.switch.plist`, that runs `ma-switch` at login and whenever the system's global preferences change, which includes the appearance. launchd is part of macOS and already running, so nothing of ours stays in memory. `switch/ma-switch uninstall` removes it.

The agent runs the script from where it is now. If you move the repository, run `install` again.

### Linux: a small listener

Linux desktops announce an appearance change on D-Bus but have no built-in way to run a command when it happens, so something has to listen. Two ways; neither is tested yet.

**Without another tool.** `ma-switch watch` listens itself, using `gdbus`, which GNOME, KDE and most desktops already have. It sleeps until the desktop announces a change. Run it as a user service:

```ini
# ~/.config/systemd/user/ma-switch.service
[Unit]
Description=Ma no Iro: follow light and dark

[Service]
ExecStart=/path/to/ma-no-iro/switch/ma-switch watch
Restart=on-failure

[Install]
WantedBy=default.target
```

```sh
systemctl --user enable --now ma-switch.service
```

**With a switcher you already use.** [darkman](https://darkman.whynothugo.nl) and Yin-Yang are separate apps that do the listening and scheduling. darkman calls its scripts with `light` or `dark`, which `ma-switch` accepts as is:

```sh
mkdir -p ~/.local/share/darkman
ln -s "$PWD/switch/ma-switch" ~/.local/share/darkman/ma-switch
```

### Windows: a scheduled task or a switcher

Windows has no built-in way to run a command when the app mode changes. Run this from whatever changes your appearance: a switcher that can run a script on each change, or two Task Scheduler tasks at your light and dark hours.

```
powershell -ExecutionPolicy Bypass -File switch\ma-switch.ps1
```

With no argument it reads the current app mode from the registry. Not tested yet.

## Adding an app

An app fits if its theme is a file on disk that it reads by name. Add one line to `switch()` in `ma-switch`, and the same in `ma-switch.ps1`: the app's theme directory and the file extension.
