# Release branding assets

The supplied production PNG artwork is stored under `app_logos/`:

- `focus.png` is the gold mark for Focus mode.
- `day.png` is the blue mark for Day mode.
- `night.png` is the mint mark for Night mode.
- Violet mode currently reuses the light day mark until a dedicated violet mark
  is supplied.

The Flutter UI chooses these transparent files from the active theme. The
square opaque launcher composites live under `assets/app_icons/previews/`.

If official SVG artwork is supplied later, add it here and preserve the same
four semantic variants:

- `focus/mark.svg`, `focus/lockup-horizontal.svg`, `focus/lockup-stacked.svg`
- `day/mark.svg`, `day/lockup-horizontal.svg`, `day/lockup-stacked.svg`
- `night/mark.svg`, `night/lockup-horizontal.svg`, `night/lockup-stacked.svg`
- `violet/mark.svg`, `violet/lockup-horizontal.svg`, `violet/lockup-stacked.svg`

Each file must have a transparent background, a stable viewBox, and outlined
letterforms.
