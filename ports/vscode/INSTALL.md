# Install Ma no Iro for Visual Studio Code

The extension is not on the Marketplace or Open VSX yet. Until it is, install it from this directory.

## From a packaged file

1. Package it (needs Node.js):

   ```sh
   cd ports/vscode
   npx @vscode/vsce package
   ```

   This writes `ma-no-iro-<version>.vsix`.

2. Install the file:

   ```sh
   code --install-extension ma-no-iro-*.vsix
   ```

   In Cursor use `cursor --install-extension`, in VSCodium `codium --install-extension`. Or open the Extensions view, choose "Install from VSIX..." in its menu and pick the file.

## Without packaging

Copy or link this directory into the editor's extensions directory and restart the editor:

```sh
ln -s "$PWD/ports/vscode" ~/.vscode/extensions/ma-no-iro
```

## Choose the flavor

Run "Preferences: Color Theme" from the command palette and pick `Ma no Iro Kuromurasaki` or `Ma no Iro Byakuroku`.

To follow the system appearance, night and day, add this to your settings:

```json
{
  "window.autoDetectColorScheme": true,
  "workbench.preferredDarkColorTheme": "Ma no Iro Kuromurasaki",
  "workbench.preferredLightColorTheme": "Ma no Iro Byakuroku"
}
```

## Recommended settings

Italics carry meaning in Ma no Iro (comments, parameters, `this`, type parameters, decorators), so use a font with a real italic. The screenshots use IBM Plex Mono at 14 px.
