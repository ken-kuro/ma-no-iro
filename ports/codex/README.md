# Ma no Iro for Codex CLI

間の色 Ma no Iro for the [Codex CLI](https://developers.openai.com/codex/), in both flavors: 黒紫 Kuromurasaki (night) and 白緑 Byakuroku (day).

The two `.tmTheme` files in `themes/` are generated from `palette.json` by `tools/build.py`. Do not edit them; edit `templates/theme.tmTheme.j2` and rebuild.

Install: see [INSTALL.md](INSTALL.md).

These are TextMate themes. Codex uses them for syntax highlighting in code blocks and diffs; the rest of its interface follows the terminal's colours, so pair this with a terminal port. The same files work in any tool that reads `.tmTheme`, such as bat and delta, though those have not been checked yet.

## What is mapped

Syntax (SPEC 6.1), markup and data (6.2), Markdown (6.3) and unified diffs (6.5), as TextMate scopes, with the styling modifiers: italic for comments, parameters, instance words, type parameters and decorators; bold for headings; underline for links.

## What is not mapped

- **The interface.** Codex has no theme format for its own chrome.
- **One name, one flavor.** Codex stores a single theme name and does not switch with the terminal, so changing flavor is by hand.
- **Semantic refinements.** A TextMate theme sees grammar scopes only, with no language server, so a few tokens that need one fall back to `text`.
