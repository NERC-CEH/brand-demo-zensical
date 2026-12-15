---
icon: lucide/type
---

# Typography

## Fonts

| Use | Font | CSS variable |
|---|---|---|
| Body text and headings | **Arimo**, falling back to Arial | `--brand-font-base`, `--brand-font-headings` |
| Code | `Cousine`, falling back to Courier New | `--brand-font-monospace` |

The brand guidelines specify Arial, but Arial is proprietary and missing from many readers' devices, such as those running Linux or Android.

Arimo is an openly licensed font with the same letter widths as Arial.
Cousine is its monospaced companion.

`brand.css` loads both from [Bunny Fonts](https://fonts.bunny.net/), a privacy-friendly mirror of Google Fonts, so `zensical.toml` sets `font = false` to stop the theme loading its own fonts from Google.

Which colour headings, links and code use is set in `extra.css`, as described in [Colours](colours.md#changing-an-elements-colour).

## Text

Body text with **bold**, *italic*, ==highlighted== and ~~struck-through~~ words, a [link](https://www.ceh.ac.uk), and a key press: ++ctrl+k++.

### A third-level heading

#### A fourth-level heading

> A block quote, for text quoted from elsewhere.

- A bulleted list
    - with a nested item
- and another item

Numbered lists suit steps that happen in order:

1. A numbered list
2. with a second item

## Admonitions

Admonitions call out text from the page around it.
Each type has a brand-colour background, set by a choice in `extra.css` as described in [Colours](colours.md#changing-an-elements-colour).
Danger keeps a red background, which is not a brand colour, so that it still reads as a warning of harm.
Icons are in the text colour for every type, because water is the only brand colour dark enough to show on a white page.

!!! note

    A note, for helpful information. Info and abstract share its colour.

!!! tip

    A tip, for a suggestion. Success shares its colour.

!!! warning

    A warning, for something to be careful about. Question shares its colour.

!!! example

    An example. Quote shares its colour.

!!! danger

    A danger, for something that could go badly wrong. Failure and bug share its colour.

??? info "A collapsible admonition"

    Hidden until clicked, which suits long or optional detail.

## Content tabs

Tabs show alternatives side by side, such as the same example in two languages.

=== "Python"

    ``` python
    print("Hello from Python!")
    ```

=== "R"

    ``` r
    print("Hello from R!")
    ```

## Code

Code is set in Cousine, both `inline` and in blocks.
Its text and background colours are among the choices described in [Colours](colours.md#changing-an-elements-colour).

``` python hl_lines="2" title="Code blocks"
def greet(name):
    print(f"Hello, {name}!") # (1)!

greet("Python")
```

1.  Code annotations attach notes to lines of code.

