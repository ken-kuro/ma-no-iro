# Install Ma no Iro for fish

Needs fish 4.3 or later (`fish --version`).

1. Copy the theme:

   ```sh
   mkdir -p ~/.config/fish/themes
   cp themes/ma-no-iro.theme ~/.config/fish/themes/
   ```

2. Try it in the current session:

   ```sh
   fish_config theme choose ma-no-iro
   ```

3. To keep it, add that same line to `~/.config/fish/config.fish`:

   ```fish
   fish_config theme choose ma-no-iro
   ```

fish follows the terminal: Byakuroku when it is light, Kuromurasaki when it is dark. To force one flavor, add `--color-theme=dark` or `--color-theme=light`.

Do not use `fish_config theme save`. It freezes the colours as universal variables and stops the switch between flavors.
