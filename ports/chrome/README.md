# Ma no Iro for Google Chrome

間の色 Ma no Iro for [Google Chrome](https://www.google.com/chrome/), in both flavors: 黒紫 Kuromurasaki (night) and 白緑 Byakuroku (day). The same themes load in other Chromium browsers such as Brave and Edge.

Each flavor is its own directory holding one `manifest.json`, generated from `palette.json` by `tools/build.py`. Do not edit them; edit `templates/manifest.json.j2` and rebuild.

Install: see [INSTALL.md](INSTALL.md).

## What is mapped

| Chrome | Token |
| --- | --- |
| Window frame, tab strip, inactive tabs | `mantle` |
| Active tab and toolbar | `base` |
| Tab and toolbar text | `text`; inactive tabs `muted` |
| Toolbar icons, bookmarks | `subtle` |
| Address bar | `surface`, `text` |
| New tab page | `base`, `text`, links `blue` |

## What is not mapped

- **One theme, one flavor.** A Chrome theme holds one set of colours and cannot follow the system appearance, so there are two themes and switching is by hand.
- **Home colour, seed, focus ring.** Chrome's theme format has no key for the active tab indicator, the focus ring or the text cursor.
- **Web pages** are not touched. This is a browser theme, not a dark mode for sites.
