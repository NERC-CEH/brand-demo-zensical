---
icon: ukceh/icon
---

# Logos

`just fetch` downloads three logo files from brand-kit:

| brand-kit file | Saved as | Used for |
|---|---|---|
| `logos/favicon.svg` | `docs/assets/favicon.svg` | The browser tab icon: black, or white when the browser is in dark mode |
| `logos/icon.svg` | `overrides/.icons/ukceh/icon.svg` | The header logo, and `:ukceh-icon:` in text |
| `logos/logo-mono.svg` | `overrides/.icons/ukceh/logo.svg` | `:ukceh-logo:` in text |

The two icons in `overrides/` are single-colour: they take the colour of the text around them, so they turn white in dark mode without a second file.
They are committed to this repository, and `just fetch` overwrites them, so a change in brand-kit shows up in `git status`.

## Header logo and favicon

In `zensical.toml`:

```toml
[project.theme]
favicon = "assets/favicon.svg"
custom_dir = "overrides"

[project.theme.icon]
logo = "ukceh/icon"
```

`custom_dir` tells Zensical to look in `overrides/` for extra files, and an SVG at `overrides/.icons/<set>/<name>.svg` becomes an icon named `<set>/<name>`.
The site logo can also be set by this icon (as opposed to an asset path).

The same icon names work anywhere Zensical takes an icon, such as a page's `icon:` in its front matter (this site's home page uses `ukceh/icon`) or a footer social link.

## Icons in text

With the emoji extension pointed at the same directory, the icons can be written in Markdown as `:<set>-<name>:`:

```toml
[project.markdown_extensions.pymdownx.emoji]
emoji_generator = "zensical.extensions.emoji.to_svg"
emoji_index = "zensical.extensions.emoji.twemoji"
options.custom_icons = ["overrides/.icons"]
```

| You write | You get |
|---|---|
| `:ukceh-icon:` | :ukceh-icon: |
| `:ukceh-logo:` | :ukceh-logo: |
| `:ukceh-icon:{ .lg }` | :ukceh-icon:{ .lg } |
| `:ukceh-logo:{ .xl }` | :ukceh-logo:{ .xl } |
| `:ukceh-logo:{ .xxl }` | :ukceh-logo:{ .xxl } |
| `[:ukceh-logo:](https://www.ceh.ac.uk)` | [:ukceh-logo:](https://www.ceh.ac.uk) |

The size classes `.lg`, `.xl` and `.xxl` need the `attr_list` extension.
