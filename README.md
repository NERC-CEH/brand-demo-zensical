# UKCEH brand demo — Zensical

A demonstration of the [UKCEH brand-kit](https://github.com/NERC-CEH/brand-kit) applied to a [Zensical](https://zensical.org/) documentation site.


## How the branding works

| File | Authored here? | What it is |
|---|---|---|
| `docs/stylesheets/brand.css` | ❌ vendored (gitignored) | Generated brand tokens, fetched from brand-kit. Never edit. |
| `docs/assets/favicon.png` | ❌ vendored (gitignored) | Brand favicon, fetched from brand-kit. |
| `overrides/.icons/ukceh/ukceh.svg` | ❌ vendored (gitignored) | `currentColor` UKCEH mark used as the header logo, fetched from brand-kit. |
| `docs/stylesheets/extra.css` | ✅ | The **only** hand-written stylesheet: bridges `--brand-*` → Zensical's `--md-*`. |
| `zensical.toml` | ✅ | Site config — loads `brand.css` before `extra.css`, disables Google Fonts, wires the custom logo icon. |


The header logo is the `currentColor` UKCEH mark, inlined as a Material custom icon so it follows the text colour and swaps light/dark automatically.
Brand fonts (Arimo/Cousine) load via a Bunny Fonts `@import` inside `brand.css`, with Zensical's built-in Google Fonts disabled (`font = false`).

## Usage

Requires [`just`](https://github.com/casey/just), [`uv`](https://docs.astral.sh/uv/) (for `uvx zensical`), and `curl`.

```sh
just fetch   # pull the vendored brand assets from brand-kit
just serve         # preview locally with live reload
just build         # build the static site into ./site
```

Run `just` with no arguments to list recipes.
