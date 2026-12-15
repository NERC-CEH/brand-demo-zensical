---
icon: lucide/rocket
---

# Quick Start

## From scratch

The quickest way to get started from scratch is to take this demo repository as a starter template.

Prerequisites: [`just`](https://github.com/casey/just), [`uv`](https://docs.astral.sh/uv/) and `curl`.

1. Clone the demo into a new directory, and point it at your own repository:

    ```sh
    git clone https://github.com/NERC-CEH/brand-demo-zensical my-site
    cd my-site
    git remote set-url origin <your repository URL>
    ```

2. Fetch the brand files and preview the site in your browser:

    ```sh
    just fetch   # brand.css, favicon and icons from brand-kit
    just serve   # live preview at http://localhost:8000
    ```

3. Make it yours: see the [Zensical documentation](https://zensical.org/docs/get-started/).

4. Build the static site into `site/`:

    ```sh
    just build
    ```

`brand.css`, the favicon and the icons are gitignored, so a fresh clone needs `just fetch` before it builds.
Run it again whenever you want brand-kit's latest version.

## For existing Zensical sites

Copy these from this repository into yours:

| From this demo | What it does |
|---|---|
| The `fetch` recipe in `justfile` | Downloads `brand.css`, the favicon and the two icons from brand-kit. Add `docs/stylesheets/brand.css`, `docs/assets/favicon.svg` and `overrides/.icons/ukceh/` to `.gitignore`. |
| `docs/stylesheets/extra.css` | Applies the brand colours and fonts to the theme. |

Then add these settings to your `zensical.toml`:

```toml
[project]
# brand.css must come before extra.css.
extra_css = ["stylesheets/brand.css", "stylesheets/extra.css"]

[project.theme]
font = false                  # brand.css loads the brand fonts
favicon = "assets/favicon.svg"
custom_dir = "overrides"      # holds the UKCEH icons

[project.theme.icon]
logo = "ukceh/icon"

# One block per colour scheme. "custom" stops the theme's own colours
# overriding extra.css.
[[project.theme.palette]]
scheme = "default"
primary = "custom"
accent = "custom"

[[project.theme.palette]]
scheme = "slate"
primary = "custom"
accent = "custom"

[project.markdown_extensions.pymdownx.emoji]
emoji_generator = "zensical.extensions.emoji.to_svg"
emoji_index = "zensical.extensions.emoji.twemoji"
options.custom_icons = ["overrides/.icons"]
```

Run `just fetch`, then build as usual.
