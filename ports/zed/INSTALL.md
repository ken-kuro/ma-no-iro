# Install Ma no Iro for Zed

1. Copy the theme family into Zed's themes directory:

   ```sh
   mkdir -p ~/.config/zed/themes
   cp themes/ma-no-iro.json ~/.config/zed/themes/
   ```

   Zed picks the file up without a restart.

2. Open the theme selector (`cmd-k cmd-t` on macOS, `ctrl-k ctrl-t` on Linux) and choose `Ma no Iro Kuromurasaki` or `Ma no Iro Byakuroku`.

To follow the system appearance, night and day, set this in `~/.config/zed/settings.json`:

```json
{
  "theme": {
    "mode": "system",
    "dark": "Ma no Iro Kuromurasaki",
    "light": "Ma no Iro Byakuroku"
  }
}
```

Italics carry meaning in Ma no Iro, so use a buffer font with a real italic.
