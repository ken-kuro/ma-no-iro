# Contributing to Ma no Iro

Ma no Iro is a palette, a specification and a set of ports. Most contributions are ports: applying the palette to one more app.

## Ask for a port

You do not have to build it. [Open a port request](https://github.com/ken-kuro/ma-no-iro/issues/new?template=port-request.yml) and say which app, and where its theme files live if you know. The list of ports started as the apps the author works in, and requests are how it grows.

If a port shows a colour that the role map in `SPEC.md` section 6 does not give it, [report a wrong colour](https://github.com/ken-kuro/ma-no-iro/issues/new?template=port-bug.yml).

## Build a port

Read `SPEC.md` sections 4, 6 and 8 first. They are the contract a port meets.

A port is one directory, `ports/<target>/`:

```
ports/ghostty/
  port.json               what the port is, and what to render
  templates/theme.j2      the app's theme format, with tokens in place of colours
  themes/...              the generated output, committed
  README.md               what is mapped, and what could not be
  INSTALL.md              steps a new user can follow without guessing
```

1. **Write `port.json`.** Copy one from a port close to yours.

   ```json
   {
     "name": "Ghostty",
     "target": "ghostty",
     "homepage": "https://ghostty.org",
     "category": "terminal",
     "also": ["Rex"],
     "install": "One sentence on how to install it.",
     "outputs": [
       {"template": "templates/theme.j2", "path": "themes/{id}", "each": "flavor"}
     ]
   }
   ```

   `category` is `editor`, `terminal`, `agent` or `app`. `also` is optional: other apps that read the same files. An output with `"each": "flavor"` is rendered once per flavor; with `"each": "once"` it is rendered once and sees both.

2. **Write the template** in the app's own theme format, using [Jinja2](https://jinja.palletsprojects.com). Colours are tokens, never values:

   ```
   background = {{ c.base }}
   cursor-color = {{ c.seed }}
   selection-background = {{ c.hl_high }}
   ```

   `{{ c.keyword }}` prints `#rrggbb`. A colour also has `.bare` (no `#`), `.rgb`, `.rgb_array`, `.floats` and `.hex8`, the translucent equivalent for apps that draw highlights over text (SPEC R10). `ansi[0]` to `ansi[15]` are the terminal colours. The top of `tools/build.py` lists everything a template receives.

3. **Build it.**

   ```sh
   pip install jinja2            # once; or use `uv run tools/build.py`
   python3 tools/build.py ghostty
   ```

   The build fails if a template contains a literal hex colour, or if any file under `ports/` holds a colour that is not in `palette.json`.

4. **Check it against the samples.** Open every file in `samples/` in the app, in both flavors, and compare with the role map. For a terminal, run `samples/terminal.sh` inside it. If a role does not show the colour the role map gives it, the port is wrong.

5. **Write `README.md` and `INSTALL.md`.** The README says what is mapped and lists everything that could not be, with the reason. When the app has no matching group, drop the role; do not approximate it with another colour.

6. **Run the full build and both checks**, then open a pull request.

   ```sh
   python3 tools/build.py            # also refreshes docs/ports.html and the README table
   python3 tools/build.py --check
   python3 tools/derive.py --check
   ```

### Rules that are easy to break

- Both flavors, always, named `Ma no Iro Kuromurasaki` and `Ma no Iro Byakuroku`, ids `ma-no-iro-kuromurasaki` and `ma-no-iro-byakuroku`.
- Code uses `keyword`, `function`, `string`, `type`, `special` and the greys. `red` and `yellow` never colour code.
- Green is for functions and added lines only.
- Selection and highlights are the grey `hl_*` tokens, never an accent.
- The seed is only the cursor, the current search match and focus.
- Never raise a colour's chroma, tint a grey, or add a gradient.

## Change the palette or the specification

Open an issue first. Colours are not picked by eye: each comes from `tools/derive.py`, and a change to a value, a token name or the ANSI map is a new palette version with a `CHANGELOG.md` entry. If you fork Ma no Iro and change its colours, please give the fork a different name.
