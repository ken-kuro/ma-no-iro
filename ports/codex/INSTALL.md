# Install Ma no Iro for Codex CLI

1. Copy both theme files:

   ```sh
   mkdir -p ~/.codex/themes
   cp themes/*.tmTheme ~/.codex/themes/
   ```

2. In Codex, run `/theme` and pick `ma-no-iro-kuromurasaki` or `ma-no-iro-byakuroku`.

   Or set it in `~/.codex/config.toml`:

   ```toml
   [tui]
   theme = "ma-no-iro-kuromurasaki"
   ```

Use the flavor that matches your terminal's background.

## Following light and dark

Codex uses one theme at a time. [`ma-switch`](../../switch/README.md) keeps a third theme, `ma-no-iro`, in step with the system appearance; Codex reads it at the next launch.
