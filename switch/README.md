# ma-switch

Most ports follow the system's light and dark by themselves. A few apps take one fixed theme and cannot. `ma-switch` covers those: when the system changes, it puts the matching flavor in place, Byakuroku by day and Kuromurasaki by night.

| App | Follows the system by itself | With ma-switch |
| --- | --- | --- |
| Neovim, Zed, Xcode, fish, opencode, Ghostty, Insomnia | yes | not needed |
| Claude Code | no | yes, in a running session |
| Codex CLI | no | yes, from the next launch |
| Google Chrome | no | no; see below |

## How it works

For each app, `ma-switch` keeps one theme file, named `ma-no-iro`, in the app's themes directory, and overwrites it with the flavor for the current appearance. It reads the flavors from this repository's `ports/` directory, so the app lists one theme, not three. You pick that theme in the app once. After that only the file changes, and no setting is edited.

It is a shell script, so there is nothing to install: `ma-switch` for macOS and Linux (POSIX `sh`), and `ma-switch.ps1` for Windows (the PowerShell that ships with Windows). A run copies at most a few small files and exits.

It only touches an app whose themes directory exists.

```sh
ma-switch              # follow the system appearance
ma-switch light        # Byakuroku
ma-switch dark         # Kuromurasaki
ma-switch status       # show what it would touch, change nothing
```

## Set it up

1. Keep this repository somewhere it can stay; `ma-switch` reads the flavors from it.
2. Create the themes directory of each app you want switched, then run `ma-switch` once to put the `ma-no-iro` theme in it:

   ```sh
   mkdir -p ~/.claude/themes ~/.codex/themes
   switch/ma-switch
   ```

   You do not need the two flavor files there. If you installed them from a port, you can delete them or keep them to pick by hand.
3. Pick that theme in each app:
   - **Claude Code**: `/theme`, then **Ma no Iro**.
   - **Codex CLI**: `/theme`, then `ma-no-iro`; or set `theme = "ma-no-iro"` under `[tui]` in `~/.codex/config.toml`.
4. Have something call it when the appearance changes, as below.

Each system tells programs about an appearance change in its own way, so `ma-switch` hooks into each one differently.

| System | How the system reports a change | What stays running |
| --- | --- | --- |
| macOS | launchd runs a command when the preferences file changes | nothing of ours |
| Linux | a signal on D-Bus from the desktop's settings portal | one sleeping `sh` and `gdbus` |
| Windows | a notice when the registry value changes | one sleeping PowerShell |

Only macOS can start a command by itself. On Linux and Windows something has to be there to hear the change, so one small process waits, asleep until the system wakes it.

### macOS

```sh
switch/ma-switch install
```

This adds a launchd agent, `~/Library/LaunchAgents/ma-no-iro.switch.plist`, that runs `ma-switch` at login and whenever the system's global preferences change, which includes the appearance. `switch/ma-switch uninstall` removes it.

The agent runs the script from where it is now. If you move the repository, run `install` again.

### Linux

`ma-switch watch` listens for the desktop's signal with `gdbus`, which GNOME, KDE and most desktops already have. Run it as a user service. Not tested yet.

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

If you already use a switcher such as [darkman](https://darkman.whynothugo.nl) or Yin-Yang, let it do the listening and skip the service. darkman calls its scripts with `light` or `dark`, which `ma-switch` accepts as is:

```sh
mkdir -p ~/.local/share/darkman
ln -s "$PWD/switch/ma-switch" ~/.local/share/darkman/ma-switch
```

### Windows

```
powershell -ExecutionPolicy Bypass -File switch\ma-switch.ps1 install
```

This adds a scheduled task, `ma-switch`, that starts at logon and waits for Windows to report a change to the app mode. `ma-switch.ps1 uninstall` removes it. Not tested yet.

The waiting process is a hidden PowerShell, which is heavier than the Linux listener: expect tens of megabytes of memory, idle. If you would rather have nothing running, skip `install` and call `ma-switch.ps1` from whatever changes your appearance.

## Adding an app

An app fits if its theme is a file on disk that it reads by name. Add one line to `switch()` in `ma-switch`, and the same in `ma-switch.ps1`: the app's port, its theme directory and the file extension.

## Why not Chrome

The same trick does not reach Chrome. A Chrome theme is an installed extension, not a file Chrome re-reads, and Chrome gives extensions no way to change the browser theme; an extension that enables another one needs a click from you each time. Chrome's own colour setting follows the system, but it derives its colours from one seed, so they are not the palette's. Switching flavor in Chrome stays by hand.
