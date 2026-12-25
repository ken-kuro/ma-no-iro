#!/usr/bin/env python3
# /// script
# requires-python = ">=3.8"
# dependencies = ["jinja2>=3"]
# ///
"""
Ma no Iro (間の色) port generator.

Every port under ports/<target>/ is rendered from palette.json through
templates. No port types a colour; this file is what keeps that true.

    python3 tools/build.py              build every port, both flavors
    python3 tools/build.py vscode       build one port (or several)
    python3 tools/build.py --check      fail if any generated file is stale
    python3 tools/build.py --list       list the ports and their outputs

A full build also writes docs/ports.html, the ports page of the website, and
the ports table in README.md, both from the port.json files.

Needs Jinja2 and nothing else: `pip install jinja2`, or run it with
`uv run tools/build.py`, which reads the dependency from the header above.

A port is a directory with a port.json:

    {
      "name": "Ghostty",                 display name of the target
      "target": "ghostty",               must equal the directory name
      "homepage": "https://ghostty.org",
      "category": "terminal",            editor, terminal, agent or app
      "also": ["Rex"],                   optional: other apps the same files serve
      "install": "One sentence on how to install it.",
      "outputs": [
        {"template": "templates/theme.j2", "path": "themes/{id}", "each": "flavor"}
      ]
    }

An output with "each": "flavor" is rendered once per flavor, and its path may
use {id} (ma-no-iro-kuromurasaki), {key} (kuromurasaki) and {name}
(Ma no Iro Kuromurasaki). An output with "each": "once" is rendered once and
sees both flavors.

What a template receives:

    palette     name, short, slug, jp, version, description
    flavors     both flavors, night first
    flavor      the current flavor ("each": "flavor" only), with
                  key, id, name, short_name, jp, appearance ("dark" or "light"),
                  home and seed_hue (hue names)
    c           the current flavor's tokens: c.keyword, c.hl_high, c.diff_add ...
                plus the aliases c.home, c.on_accent and c.cursor_text
    ansi        the current flavor's 16 ANSI colours, by index

    A colour prints as "#rrggbb". It also has
      .hex      "#rrggbb"            .bare       "rrggbb"
      .rgb      "r, g, b"            .r .g .b    integers
      .rgb_array "[r, g, b]"         .floats     "r g b 1", each 0 to 1 (Xcode)
      .hex8     the alpha.hex8 equivalent, "#rrggbbaa" (R10); an error if the
                token has none        .bare8     the same without "#"
      .rgba     "r, g, b, a" of the alpha equivalent, a in 0..1
      .token    the token name

Three checks run on every build (SPEC section 8, "generated, not typed"):

  1. a template may not contain a literal hex colour;
  2. no file under ports/ may contain a hex colour that is not in palette.json;
  3. every generated .json file must parse.
"""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PALETTE = os.path.join(ROOT, "palette.json")
PORTS = os.path.join(ROOT, "ports")
TEMPLATES = os.path.join(ROOT, "tools", "templates")
README = os.path.join(ROOT, "README.md")
PORTS_PAGE = os.path.join(ROOT, "docs", "ports.html")
REPO = "https://github.com/ken-kuro/ma-no-iro"

# The groups the ports page and the README list ports under, in order.
CATEGORIES = [
    ("editor", "Editors"),
    ("terminal", "Terminals and shells"),
    ("agent", "Coding agents"),
    ("app", "Other apps"),
]

# "#" followed by exactly 3, 4, 6 or 8 hex digits, and nothing word-like after.
HEX_RE = re.compile(r"#(?:[0-9a-fA-F]{8}|[0-9a-fA-F]{6}|[0-9a-fA-F]{3,4})(?![0-9a-zA-Z_])")
# Files the output scan does not read.
BINARY_EXT = {".png", ".jpg", ".jpeg", ".gif", ".webp", ".ico", ".vsix", ".woff", ".woff2"}


class BuildError(Exception):
    pass


class Color(str):
    """A palette colour. Prints as "#rrggbb"; see the module docstring."""

    def __new__(cls, token, entry):
        self = super().__new__(cls, entry["hex"])
        self.token = token
        self._alpha = (entry.get("alpha") or {}).get("hex8")
        return self

    @property
    def hex(self):
        return str(self)

    @property
    def bare(self):
        return str(self)[1:]

    @property
    def r(self):
        return int(self.bare[0:2], 16)

    @property
    def g(self):
        return int(self.bare[2:4], 16)

    @property
    def b(self):
        return int(self.bare[4:6], 16)

    @property
    def rgb(self):
        return "%d, %d, %d" % (self.r, self.g, self.b)

    @property
    def rgb_array(self):
        return "[%d, %d, %d]" % (self.r, self.g, self.b)

    @property
    def floats(self):
        return "%.6f %.6f %.6f 1" % (self.r / 255, self.g / 255, self.b / 255)

    @property
    def hex8(self):
        if not self._alpha:
            raise BuildError(
                "token '%s' has no alpha equivalent in palette.json; "
                "use the opaque colour (SPEC R10)" % self.token
            )
        return self._alpha

    @property
    def bare8(self):
        return self.hex8[1:]

    @property
    def rgba(self):
        h = self.bare8
        return "%d, %d, %d, %s" % (
            int(h[0:2], 16),
            int(h[2:4], 16),
            int(h[4:6], 16),
            ("%.3f" % (int(h[6:8], 16) / 255)).rstrip("0").rstrip("."),
        )


class Tokens(dict):
    """Token lookup by attribute. An unknown token is an error, not a fallback:
    SPEC 6.9 is about what a target does not recognise, not about typos."""

    def __getattr__(self, name):
        try:
            return self[name]
        except KeyError:
            raise BuildError("unknown token '%s'" % name)


def load_palette():
    with open(PALETTE, encoding="utf-8") as f:
        raw = json.load(f)
    slug = raw["slug"]
    flavors = []
    for key, fl in raw["flavors"].items():
        tokens = Tokens()
        for section in ("colors", "derived"):
            for token, entry in fl[section].items():
                tokens[token] = Color(token, entry)
        for alias, target in fl["aliases"].items():
            tokens[alias] = tokens[target]
        ansi = [None] * 16
        for group in ("normal", "bright"):
            for name, entry in fl["ansi"][group].items():
                ansi[entry["index"]] = Color("ansi_%s_%s" % (group, name), entry)
        flavors.append(
            {
                "key": key,
                "id": "%s-%s" % (slug, key),
                "name": "%s %s" % (raw["name"], fl["name"]),
                "short_name": fl["name"],
                "jp": fl["jp"],
                "appearance": fl["appearance"],
                "home": fl["home"],
                "seed_hue": fl["seed_hue"],
                "c": tokens,
                "ansi": ansi,
            }
        )
    meta = {k: raw[k] for k in ("name", "short", "slug", "jp", "version", "description")}
    return meta, flavors


def allowed_hex(flavors):
    """Every colour a port may write: each token and ANSI colour, opaque or as
    its alpha equivalent."""
    ok = set()
    for fl in flavors:
        for col in list(fl["c"].values()) + fl["ansi"]:
            ok.add(col.hex.lower())
            if col._alpha:
                ok.add(col._alpha.lower())
    return ok


def make_env(port_dir):
    try:
        import jinja2
    except ImportError:
        sys.exit(
            "tools/build.py needs Jinja2. Install it with `pip install jinja2`, "
            "or run `uv run tools/build.py`."
        )
    return jinja2.Environment(
        loader=jinja2.FileSystemLoader(port_dir),
        undefined=jinja2.StrictUndefined,
        keep_trailing_newline=True,
        trim_blocks=True,
        lstrip_blocks=True,
        autoescape=False,
    )


def read_manifest(target):
    port_dir = os.path.join(PORTS, target)
    path = os.path.join(port_dir, "port.json")
    if not os.path.isfile(path):
        raise BuildError("ports/%s has no port.json" % target)
    with open(path, encoding="utf-8") as f:
        manifest = json.load(f)
    for field in ("name", "target", "homepage", "category", "install", "outputs"):
        if field not in manifest:
            raise BuildError("ports/%s/port.json is missing '%s'" % (target, field))
    if manifest["category"] not in dict(CATEGORIES):
        raise BuildError(
            "ports/%s/port.json: category must be one of %s"
            % (target, ", ".join(k for k, _ in CATEGORIES))
        )
    if manifest["target"] != target:
        raise BuildError(
            "ports/%s/port.json says target '%s'" % (target, manifest["target"])
        )
    return port_dir, manifest


def render_port(target, meta, flavors):
    """Return {absolute output path: text} for one port."""
    port_dir, manifest = read_manifest(target)
    env = make_env(port_dir)
    rendered = {}
    for out in manifest["outputs"]:
        src = os.path.join(port_dir, out["template"])
        with open(src, encoding="utf-8") as f:
            literal = HEX_RE.findall(f.read())
        if literal:
            raise BuildError(
                "ports/%s/%s contains literal hex colours (%s); read them from "
                "the palette instead" % (target, out["template"], ", ".join(sorted(set(literal))))
            )
        template = env.get_template(out["template"])
        base = {"palette": meta, "flavors": flavors, "port": manifest}
        each = out.get("each", "flavor")
        if each == "flavor":
            jobs = [
                (
                    out["path"].format(id=fl["id"], key=fl["key"], name=fl["name"]),
                    dict(base, flavor=fl, c=fl["c"], ansi=fl["ansi"]),
                )
                for fl in flavors
            ]
        elif each == "once":
            jobs = [(out["path"], base)]
        else:
            raise BuildError("ports/%s: unknown \"each\": %r" % (target, each))
        for rel, context in jobs:
            try:
                text = template.render(**context)
            except BuildError as e:
                raise BuildError("ports/%s/%s: %s" % (target, out["template"], e))
            if rel.endswith(".json"):
                try:
                    json.loads(text)
                except ValueError as e:
                    raise BuildError("ports/%s/%s is not valid JSON: %s" % (target, rel, e))
            path = os.path.join(port_dir, rel)
            if path in rendered:
                raise BuildError("ports/%s writes %s twice" % (target, rel))
            rendered[path] = text
    return rendered


def replace_region(text, name, body, path):
    """Replace what sits between <!-- name:start --> and <!-- name:end -->."""
    start, end = "<!-- %s:start -->" % name, "<!-- %s:end -->" % name
    if start not in text or end not in text:
        raise BuildError("%s has no %s ... %s region" % (os.path.relpath(path, ROOT), start, end))
    head, rest = text.split(start, 1)
    _, tail = rest.split(end, 1)
    return head + start + "\n" + body.strip("\n") + "\n" + end + tail


def render_site(meta, flavors):
    """The ports page and the ports table in the README, from every port.json.
    Rendered only on a full build, so the list is always the whole list."""
    groups = []
    for key, title in CATEGORIES:
        ports = [m for m in (read_manifest(t)[1] for t in all_targets()) if m["category"] == key]
        if ports:
            groups.append({"key": key, "title": title, "ports": sorted(ports, key=lambda m: m["name"].lower())})
    env = make_env(TEMPLATES)
    context = {"palette": meta, "flavors": flavors, "groups": groups, "repo": REPO}
    page = env.get_template("ports.html.j2").render(**context)
    table = env.get_template("ports.md.j2").render(**context)
    with open(README, encoding="utf-8") as f:
        readme = replace_region(f.read(), "ports", table, README)
    return {PORTS_PAGE: page, README: readme}


def scan_file(path, ok, bad):
    with open(path, encoding="utf-8") as f:
        for n, line in enumerate(f.read().splitlines(), 1):
            for found in HEX_RE.findall(line):
                if found.lower() not in ok:
                    bad.append("%s:%d: %s" % (os.path.relpath(path, ROOT), n, found))


def scan_outputs(targets, ok):
    """Fail on any hex colour under ports/<target>/ that the palette does not hold."""
    bad = []
    for target in targets:
        for dirpath, dirnames, filenames in os.walk(os.path.join(PORTS, target)):
            dirnames[:] = [d for d in dirnames if d not in (".git", "node_modules")]
            for name in filenames:
                if os.path.splitext(name)[1].lower() in BINARY_EXT or name == ".DS_Store":
                    continue
                path = os.path.join(dirpath, name)
                try:
                    with open(path, encoding="utf-8") as f:
                        lines = f.read().splitlines()
                except UnicodeDecodeError:
                    continue
                for n, line in enumerate(lines, 1):
                    for found in HEX_RE.findall(line):
                        if found.lower() not in ok:
                            bad.append("%s:%d: %s" % (os.path.relpath(path, ROOT), n, found))
    if bad:
        raise BuildError(
            "hex colours that are not in palette.json:\n  " + "\n  ".join(bad)
        )


def all_targets():
    if not os.path.isdir(PORTS):
        return []
    return sorted(
        d for d in os.listdir(PORTS) if os.path.isfile(os.path.join(PORTS, d, "port.json"))
    )


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    flags = {a for a in sys.argv[1:] if a.startswith("--")}
    unknown = flags - {"--check", "--list"}
    if unknown:
        sys.exit("unknown option: %s" % ", ".join(sorted(unknown)))

    targets = args or all_targets()
    if not targets:
        sys.exit("no ports found under ports/")
    meta, flavors = load_palette()

    try:
        rendered = {}
        for target in targets:
            rendered.update(render_port(target, meta, flavors))
        site = render_site(meta, flavors) if not args else {}
        rendered.update(site)

        if "--list" in flags:
            for target in targets:
                _, manifest = read_manifest(target)
                print("%s  (%s)" % (target, manifest["name"]))
                for path in sorted(rendered):
                    if path.startswith(os.path.join(PORTS, target) + os.sep):
                        print("  " + os.path.relpath(path, ROOT))
            return

        if "--check" in flags:
            stale = []
            for path, text in sorted(rendered.items()):
                try:
                    with open(path, encoding="utf-8") as f:
                        current = f.read()
                except FileNotFoundError:
                    current = None
                if current != text:
                    stale.append(os.path.relpath(path, ROOT))
            if stale:
                raise BuildError(
                    "generated files are stale; run python3 tools/build.py:\n  "
                    + "\n  ".join(stale)
                )
        else:
            for path, text in sorted(rendered.items()):
                os.makedirs(os.path.dirname(path), exist_ok=True)
                with open(path, "w", encoding="utf-8", newline="\n") as f:
                    f.write(text)

        scan_outputs(targets, allowed_hex(flavors))
        if PORTS_PAGE in site:
            bad = []
            scan_file(PORTS_PAGE, allowed_hex(flavors), bad)
            if bad:
                raise BuildError("hex colours that are not in palette.json:\n  " + "\n  ".join(bad))
    except BuildError as e:
        sys.exit("build failed: %s" % e)

    verb = "checked" if "--check" in flags else "built"
    print(
        "%s %d file%s in %d port%s from palette %s: %s"
        % (
            verb,
            len(rendered),
            "" if len(rendered) == 1 else "s",
            len(targets),
            "" if len(targets) == 1 else "s",
            meta["version"],
            ", ".join(targets),
        )
    )


if __name__ == "__main__":
    main()
