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

## Brave

The optional H6 theme in `brave/` uses Brave’s native theme format. Enable
Ultra dark in Appearance, then copy the files outside this checkout so the
browser can write its theme cache without changing the reviewed theme.

```bash
cd ~/.local/share/themes/primary-space
install -d ~/.local/share/brave-primary-space
install -m 644 brave/{manifest.json,toolbar.png,toolbar@2x.png} ~/.local/share/brave-primary-space/
```

In `brave://extensions`, enable Developer mode and use **Load unpacked** on
`~/.local/share/brave-primary-space`. Repeat after copying a new version.
Brave must be free to choose the theme color. A managed `BrowserThemeColor`
overrides custom themes. Reset the theme in Appearance to remove H6.

Brave tiles the toolbar image across the window and clips it to the selected
tab. Each row of both PNGs must be uniform across its width. The gold line
is centered at 50.5 logical pixels with 55% coverage over #060606. The tab’s
own edge softens the tips. A horizontal fade in the image repeats inside
resized tabs. Check both scales and several tab widths after changing it.
Night Sky handles the optional field outlines on web pages separately.

## Palette

- Background: `#262626`
- Foreground: `#e6e6e6`
- Active accent: `#ffcc66`
- Selection: `#404040`
- Error: `#e65c5c`

Licensed under the [MIT License](LICENSE).
