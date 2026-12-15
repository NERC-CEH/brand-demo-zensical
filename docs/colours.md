---
icon: lucide/palette
---

# Colours

The brand fixes the UKCEH colours, and black text on a white page (white on black in dark mode).
Which brand colour goes on which part of the site, such as the header or the links, is up to each site.

<style>
  .brand-swatches {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(8rem, 1fr));
    gap: 1rem;
    margin: 1rem 0;
  }
  .brand-swatches figure { margin: 0; width: 100%; align-items: stretch; }
  .brand-swatches .chip {
    height: 4rem;
    border-radius: 0.3rem;
    border: 1px solid var(--md-default-fg-color--lightest);
  }
  .brand-swatches figcaption {
    margin-top: 0.4rem;
    font-size: 0.75rem;
    line-height: 1.3;
  }
  .brand-swatches figcaption code { font-size: 0.7rem; }
</style>

## Palette

Every swatch on this page is drawn from a `--brand-*` CSS variable in the fetched `brand.css`, so the page always shows the current brand.
The palette is the same in light and dark mode.

<div class="brand-swatches" markdown>
<figure><div class="chip" style="background-color: var(--brand-water)"></div><figcaption><code>--brand-water</code><br>#477AE2</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-land)"></div><figcaption><code>--brand-land</code><br>#90A968</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-data)"></div><figcaption><code>--brand-data</code><br>#DBFE52</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-air)"></div><figcaption><code>--brand-air</code><br>#D6EAE6</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-earth)"></div><figcaption><code>--brand-earth</code><br>#D7B7AA</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-black)"></div><figcaption><code>--brand-black</code><br>#000000</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-white)"></div><figcaption><code>--brand-white</code><br>#FFFFFF</figcaption></figure>
</div>

`brand.css` also defines `--brand-charcoal` and `--brand-light-grey`, neutrals that are not official brand colours, which this site uses as code block backgrounds.

## Tints

Each colour has 75%, 50% and 25% opacity tints, such as `--brand-water-75`.
They blend with whatever is behind them, so they look different in light and dark mode.

<div class="brand-swatches" markdown>
<figure><div class="chip" style="background-color: var(--brand-water)"></div><figcaption><code>water</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-water-75)"></div><figcaption><code>water-75</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-water-50)"></div><figcaption><code>water-50</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-water-25)"></div><figcaption><code>water-25</code></figcaption></figure>
</div>

<div class="brand-swatches" markdown>
<figure><div class="chip" style="background-color: var(--brand-land)"></div><figcaption><code>land</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-land-75)"></div><figcaption><code>land-75</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-land-50)"></div><figcaption><code>land-50</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-land-25)"></div><figcaption><code>land-25</code></figcaption></figure>
</div>

<div class="brand-swatches" markdown>
<figure><div class="chip" style="background-color: var(--brand-data)"></div><figcaption><code>data</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-data-75)"></div><figcaption><code>data-75</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-data-50)"></div><figcaption><code>data-50</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-data-25)"></div><figcaption><code>data-25</code></figcaption></figure>
</div>

<div class="brand-swatches" markdown>
<figure><div class="chip" style="background-color: var(--brand-air)"></div><figcaption><code>air</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-air-75)"></div><figcaption><code>air-75</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-air-50)"></div><figcaption><code>air-50</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-air-25)"></div><figcaption><code>air-25</code></figcaption></figure>
</div>

<div class="brand-swatches" markdown>
<figure><div class="chip" style="background-color: var(--brand-earth)"></div><figcaption><code>earth</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-earth-75)"></div><figcaption><code>earth-75</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-earth-50)"></div><figcaption><code>earth-50</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-earth-25)"></div><figcaption><code>earth-25</code></figcaption></figure>
</div>


## Changing an element's colour

`brand.css` defines UKCEH's colour palette, but it is up to you how you apply these colours to different elements on the page.

In this example, `zensical.toml` loads extra styling through `stylesheets/extra.css`.
This file contains a CHOICES section which maps brand colours to site colours (one block for light mode and one for dark mode), which looks something like this:

```css
[data-md-color-scheme="default"] {
  --site-text: var(--brand-black);            /* fixed by the brand */
  --site-page: var(--brand-white);            /* fixed by the brand */
  --site-header-bg: var(--brand-black);
  --site-header-fg: var(--brand-white);
  ...
}
```

Each choice sets the colour of these elements:

| Choice | Elements |
|---|---|
| `--site-text`, `--site-page` | Page text and background, fixed by the brand |
| `--site-header-bg`, `--site-header-fg` | Header background, and its title, logo, icons and search box |
| `--site-footer-bg`, `--site-footer-fg` | Footer bar background, and its copyright text, links and social icons |
| `--site-accent` | Links, the active navigation item, and hover highlights |
| `--site-heading` | Headings |
| `--site-code-fg`, `--site-code-bg` | Code text and background, both inline and in blocks, as shown in [Typography](typography.md#code) |
| `--site-admonition-note`, `-tip`, `-warning`, `-example` | Admonition backgrounds, each for a group of types, as shown in [Typography](typography.md#admonitions); danger keeps a red background |

To make the header blue in light mode, you would replace the existing settings with

```css
  --site-header-bg: var(--brand-water);
  --site-header-fg: var(--brand-black);
```

White text on water is too low-contrast to read comfortably, so the text changes to black as well.
