# Release checklist: Visual Studio Code

Publishing needs the owner's accounts and tokens. Nothing here is automated.

## Before the first release

- [ ] Decide the publisher id. `package.json` says `ma-no-iro`; the name was free on 2026-09-29 and is not claimed yet. If another id is used, change it in `templates/package.json.j2` and rebuild.
- [ ] Create the publisher on the Visual Studio Marketplace and the namespace on Open VSX.
- [ ] Add a 256 px `icon.png` here and an `"icon"` field to the template.
- [ ] Copy the repository's `LICENSE` into this directory, since the package must carry its own.
- [ ] Add a screenshot of each flavor using `samples/palette.ts` to `README.md`.

## Every release

- [ ] `python3 tools/derive.py --check`
- [ ] `python3 tools/build.py --check`
- [ ] The extension version is the palette version. If only the port changed, decide whether to bump the palette patch version or to give the extension its own version.
- [ ] `npx @vscode/vsce package`, install the `.vsix`, and open every file in `samples/` in both flavors.
- [ ] `npx @vscode/vsce publish` (Marketplace) and `npx ovsx publish` (Open VSX).
