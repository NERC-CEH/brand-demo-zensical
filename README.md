# UKCEH brand demo — Zensical

A demonstration of the [UKCEH brand-kit](https://github.com/NERC-CEH/brand-kit) applied to a [Zensical](https://zensical.org/) documentation site.

## Usage

Requires [`just`](https://github.com/casey/just), [`uv`](https://docs.astral.sh/uv/) (for `uvx zensical`), and `curl`.

```sh
just fetch     # pull the vendored brand assets from brand-kit
just serve     # preview locally with live reload
just build     # build the static site into ./site
```

Run `just` with no arguments to list recipes.
