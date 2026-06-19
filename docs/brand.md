---
icon: lucide/palette
---

# Brand showcase

This page exercises the UKCEH brand tokens published by
[brand-kit](https://github.com/NERC-CEH/brand-kit). Every colour below is read
from a `--brand-*` CSS custom property defined in the fetched `brand.css`, so
this page is a live view of the brand — nothing here is hand-coloured.

!!! tip "Toggle light/dark"

    Use the :material-brightness-7: / :material-brightness-4: switch in the
    header. The **semantic roles** below are mode-aware and will change; the
    fixed **palette** swatches will not.

<style>
  .brand-swatches {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(8rem, 1fr));
    gap: 1rem;
    margin: 1rem 0;
  }
  .brand-swatches figure { margin: 0; }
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

## Primary palette

<div class="brand-swatches" markdown>
<figure><div class="chip" style="background-color: var(--brand-water)"></div><figcaption>water<br><code>#477AE2</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-land)"></div><figcaption>land<br><code>#90A968</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-data)"></div><figcaption>data<br><code>#DBFE52</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-air)"></div><figcaption>air<br><code>#D6EAE6</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-earth)"></div><figcaption>earth<br><code>#D7B7AA</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-black)"></div><figcaption>black<br><code>#000000</code></figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-white)"></div><figcaption>white<br><code>#FFFFFF</code></figcaption></figure>
</div>

### Tints

The `*-75 / *-50 / *-25` variants are alpha tints — they composite against
whatever is behind them, so they read differently in light vs. dark mode.

<div class="brand-swatches" markdown>
<figure><div class="chip" style="background-color: var(--brand-water-75)"></div><figcaption>water-75</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-water-50)"></div><figcaption>water-50</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-water-25)"></div><figcaption>water-25</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-data-75)"></div><figcaption>data-75</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-data-50)"></div><figcaption>data-50</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-data-25)"></div><figcaption>data-25</figcaption></figure>
</div>

## Semantic roles

These map to meaning, not to a fixed colour, and adapt to light/dark. They are
what downstream toolchains (and this site's bridge) actually consume.

<div class="brand-swatches" markdown>
<figure><div class="chip" style="background-color: var(--brand-primary)"></div><figcaption>primary<br>links / active</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-secondary)"></div><figcaption>secondary<br>quotes / captions</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-tertiary)"></div><figcaption>tertiary<br>accent</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-success)"></div><figcaption>success</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-info)"></div><figcaption>info</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-warning)"></div><figcaption>warning</figcaption></figure>
<figure><div class="chip" style="background-color: var(--brand-danger)"></div><figcaption>danger<br>(placeholder)</figcaption></figure>
</div>

## Typography

Body text is set in **Arimo** (an Arial-metric, Apache-licensed substitute),
loaded via Bunny Fonts. Code is set in **Cousine** (Courier-metric).

# Heading level 1
## Heading level 2
### Heading level 3
#### Heading level 4

Regular paragraph text with **bold**, *italic*, and a
[hyperlink](https://www.ceh.ac.uk) so you can check the link colour against the
page background. Here is some `inline code` for good measure.

```python
def brand(token: str) -> str:
    """Resolve a brand token to its CSS custom property."""
    return f"var(--brand-{token})"
```

## Components in context

> A block quote, which uses the secondary role for its accent.

!!! note

    A **note** admonition — picks up the info/primary accent.

!!! warning

    A **warning** admonition — picks up the warning role.

| Token | Light | Dark |
|---|---|---|
| `primary` | water (blue) | data (green) |
| `success` | land (green) | data (green) |
| `info` | water (blue) | water (blue) |
