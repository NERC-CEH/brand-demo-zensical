brand_repo := "NERC-CEH/brand-kit"
brand_ref  := "main"  # TODO: pin to a specific tag
brand_raw := "https://raw.githubusercontent.com/" + brand_repo + "/" + brand_ref

# List available recipes (default when you run `just` with no arguments).
_:
    @just --list

# Fetch brand.css + favicon + the custom header-logo icon from brand-kit.
fetch:
    mkdir -p docs/stylesheets docs/assets overrides/.icons/ukceh
    curl -sSfL "{{brand_raw}}/brand.css"  -o docs/stylesheets/brand.css
    curl -sSfL "{{brand_raw}}/logos/favicon.svg"  -o docs/assets/favicon.svg
    curl -sSfL "{{brand_raw}}/logos/icon.svg"  -o overrides/.icons/ukceh/icon.svg
    curl -sSfL "{{brand_raw}}/logos/logo-mono.svg"  -o overrides/.icons/ukceh/logo.svg
    @echo "Fetched brand assets from {{brand_repo}}@{{brand_ref}}"

# Build the static site into ./site
build:
    uvx zensical build --clean

# Serve locally with live reload
serve:
    uvx zensical serve
