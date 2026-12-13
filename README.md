# Primary Space

A dark, translucent Omarchy 4 theme based on the Matte Candy palette. It uses
charcoal surfaces, soft neutral text, and a warm yellow active accent across
Hyprland, the Omarchy shell, terminals, Neovim, btop, GTK, and the lock screen.

## Install

```bash
omarchy theme install https://github.com/LandMineDevelopment/primary-space
omarchy theme set primary-space
```

Update an installed copy with `omarchy theme update`. Commit local theme edits
before updating so they remain recoverable. This theme is versioned separately
from [omarchy_configs](https://github.com/LandMineDevelopment/omarchy_configs).

Popup surfaces use black at 92% opacity with the warm yellow border so text stays
readable over busy backgrounds. Other surfaces retain the charcoal palette.
Omarchy regenerates executable theme formats from `colors.toml` when installing
a cloned theme; personal behavior belongs in the config repository, not here.

## T3 Code Nightly

Choose **Omarchy** in T3 Code. Omarchy publishes `t3code.json` and
`t3code.css` together on each theme switch. To refresh just T3 after editing
the active theme, run `omarchy theme set t3code`.

Messages sit directly on the canvas. Sent text is pale gold (`#ffe6a3`)
and replies are white. Both stay fully opaque. The selected chat has a narrow
gold edge over a 22% black fill. The composer keeps its dark backing for
readability. Desktop transparency also needs a transparent native
window and the T3-specific Hyprland rule in `omarchy_configs`. The palette
works with the stock opaque window too.

## Palette

- Background: `#262626`
- Foreground: `#e6e6e6`
- Active accent: `#ffcc66`
- Selection: `#404040`
- Error: `#e65c5c`

Licensed under the [MIT License](LICENSE).
