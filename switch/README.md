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

It is one Python file with no dependencies. It runs, copies at most a few small files and exits, so nothing stays in memory. It does not watch anything itself: your system already knows when the appearance changes, and calls it.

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
4. Have your system call it, as below.

### macOS

```sh
switch/ma-switch install
```

This adds a launchd agent, `~/Library/LaunchAgents/ma-no-iro.switch.plist`, that runs `ma-switch` at login and whenever the system's global preferences change, which includes the appearance. launchd is already running, so there is no extra background process. `switch/ma-switch uninstall` removes it.

The agent runs the script from where it is now. If you move the repository, run `install` again.

### Linux

With [darkman](https://darkman.whynothugo.nl), which calls its scripts with `light` or `dark`:

```sh
mkdir -p ~/.local/share/darkman
ln -s "$PWD/switch/ma-switch" ~/.local/share/darkman/ma-switch
```

Yin-Yang and the GNOME and KDE schedulers can run a command on each change too; give them `ma-switch light` and `ma-switch dark`. Not tested on Linux yet.

### Windows

Run `python switch\ma-switch` from whatever changes your appearance: a tool that can run a script on each switch, or two scheduled tasks at your light and dark hours. With no argument it reads the current app mode from the registry. Not tested on Windows yet.

## Adding an app

An app fits if its theme is a file on disk that it reads by name. Add one line to `targets()` in `ma-switch`: the app's theme directory, the file extension, and how to make the active file.
