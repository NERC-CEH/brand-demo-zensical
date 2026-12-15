# UKCEH Brand Demo: Zensical

A demonstration of the [UKCEH brand-kit](https://github.com/NERC-CEH/brand-kit) applied to a [Zensical](https://zensical.org/) documentation site.

Please see the [**published demo site**](https://nerc-ceh.github.io/brand-demo-zensical) for a preview and usage instructions.

> [!WARNING]
> This is an alpha, and has not yet been approved by the UKCEH brand team.

## Feedback / Questions

Please open a GitHub issue on the appropriate repository: [brand-kit](https://github.com/NERC-CEH/brand-kit/issues) for general brand-related issues or [brand-demo-zensical](https://github.com/NERC-CEH/brand-demo-zensical/issues) if it concerns this demo site specifically.

Alternatively, feel free to contact me (Joe Marsh Rossney) by UKCEH email/teams.

## Developer setup

This assumes you have `just`, `uv` and `curl` installed.

```sh
just fetch     # pull the vendored brand assets from brand-kit
just serve     # preview locally with live reload
just build     # build the static site into ./site
```

## Licence

The code and documentation in this repository are released under the [MIT licence](LICENSE).

However, **this does not cover the UKCEH logos**.
See brand-kit's [`logos/NOTICE.md`](https://github.com/NERC-CEH/brand-kit/blob/main/logos/NOTICE.md).
