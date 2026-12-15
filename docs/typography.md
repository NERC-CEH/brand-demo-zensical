---
icon: lucide/type
---

# Typography

## Fonts

| Use | Font | CSS variable |
|---|---|---|
| Body text and headings | **Arimo**, falling back to Arial | `--brand-font-base`, `--brand-font-headings` |
| Code | `Cousine`, falling back to Courier New | `--brand-font-monospace` |

The brand guidelines specify Arial, but this is a proprietary font and is not available on Linux (almost certainly what your GitHub docs workflow is running on).

Arimo is an openly licensed font with the same letter widths as Arial.
Cousine is its monospaced companion.

`brand.css` loads both from [Bunny Fonts](https://fonts.bunny.net/), a privacy-friendly mirror of Google Fonts, so `zensical.toml` sets `font = false` to stop the theme loading its own fonts from Google.

Which colour headings, links and code use is set in `extra.css`, as described in [Colours](colours.md#changing-an-elements-colour).

## Code blocks

TODO: explain how to set the code block foreground and background
WAIT: this should be in colours!

``` python hl_lines="2" title="Code blocks"
def greet(name):
    print(f"Hello, {name}!") # (1)!

greet("Python")
```

1.  Code annotations attach notes to lines of code.

