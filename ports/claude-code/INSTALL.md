# Install Ma no Iro for Claude Code

1. Copy both theme files:

   ```sh
   mkdir -p ~/.claude/themes
   cp themes/ma-no-iro-kuromurasaki.json themes/ma-no-iro-byakuroku.json ~/.claude/themes/
   ```

2. In Claude Code, run `/theme` and pick `Ma no Iro Kuromurasaki` or `Ma no Iro Byakuroku`.

Claude Code watches the directory, so the themes appear in a running session. If they do not show in `/theme` the first time, restart Claude Code once.

Use the flavor that matches your terminal's background: Kuromurasaki on a dark terminal, Byakuroku on a light one.

## Following light and dark

Each flavor is its own entry in `/theme`, and Claude Code uses one at a time. Its Auto option follows the terminal's background, but Claude Code documents no way to give Auto a pair of custom themes.

[`ma-switch`](../../switch/README.md) fills the gap. It keeps a third theme, **Ma no Iro**, and rewrites it when the system appearance changes. Claude Code reloads theme files as they change, so a running session follows along.

## A different config directory

If you start Claude Code with `CLAUDE_CONFIG_DIR` set, it reads themes from that directory and not from `~/.claude`. Copy the files there:

```sh
mkdir -p "$CLAUDE_CONFIG_DIR/themes"
cp themes/ma-no-iro-kuromurasaki.json themes/ma-no-iro-byakuroku.json "$CLAUDE_CONFIG_DIR/themes/"
```
