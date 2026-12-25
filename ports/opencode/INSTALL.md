# Install Ma no Iro for opencode

Needs opencode 2 (`opencode --version`).

1. Copy the theme:

   ```sh
   mkdir -p ~/.config/opencode/themes
   cp themes/ma-no-iro.json ~/.config/opencode/themes/
   ```

2. Select it in `~/.config/opencode/cli.json`:

   ```json
   {
     "$schema": "https://opencode.ai/v2/cli.json",
     "theme": { "name": "ma-no-iro", "mode": "system" }
   }
   ```

   Keep any other keys the file already has. `mode` is `system` (follow the terminal), `dark` (Kuromurasaki) or `light` (Byakuroku).

3. Restart opencode.
