# Install Ma no Iro for Ghostty

Needs Ghostty 1.2.0 or later.

1. Copy both theme files into Ghostty's themes directory:

   ```sh
   mkdir -p ~/.config/ghostty/themes
   cp themes/ma-no-iro-kuromurasaki themes/ma-no-iro-byakuroku ~/.config/ghostty/themes/
   ```

2. Add one line to `~/.config/ghostty/config`.

   To follow the system appearance, night and day:

   ```
   theme = dark:ma-no-iro-kuromurasaki,light:ma-no-iro-byakuroku
   ```

   Or one flavor always:

   ```
   theme = ma-no-iro-kuromurasaki
   ```

3. Reload the configuration (`cmd+shift+,` on macOS, `ctrl+shift+,` on Linux) or restart Ghostty.

To confirm Ghostty sees the themes, run `ghostty +list-themes` and look for the two `ma-no-iro` names.

A colour set in your own config (`background`, `palette` and so on) overrides the theme. Remove those lines if the flavor does not look right.

## Rex

Rex reads Ghostty theme files. In Rex, open Settings, Theme, choose **Import**, and pick `themes/ma-no-iro-kuromurasaki` and then `themes/ma-no-iro-byakuroku`. Set the first as the dark theme and the second as the light theme.
