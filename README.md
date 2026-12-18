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

## Wallpaper and tint

For the personal desktop, use the reviewed theme pin in `omarchy_configs`
and its `./configctl theme --apply` command. The personal theme link keeps
the Lua settings intact. Hyprland applies two blur passes at size 3 and 60%
brightness after the shell overlays load. Ghostty requests blur itself,
including in ordinary new windows. Ghostty, Grok Bot and Codex Desktop use
a 45% black background. T3's launcher mixes its root color with 50% clear.
The theme gives that root a 90% black source to produce the same 45% tint.

Night Sky uses `backdrop.css` to match the native blur in Brave and Discord.
Bundle the same stylesheet with the extension when updating the theme pin.
With the extension installed, the personal theme publishes visible Brave
and Discord rectangles in its local `tiles.json` so both panes show the same
part of the planet as the desktop. This generated file contains only geometry
and window type and focus flags. Keep it out of Git. Without the geometry,
the extension centers its wallpaper in each pane. Use the first wallpaper
and default dimming to match the desktop.

Keep window opacity at 100% so the foreground stays sharp in every pane.

## T3 Code Nightly

Choose **Omarchy** in T3 Code. Omarchy publishes `t3code.json` and
`t3code.css` together on each theme switch. To refresh just T3 after editing
the active theme, run `omarchy theme set t3code`.

Messages sit directly on the canvas. Sent text is pale gold (`#ffe6a3`)
and replies are white. Both stay fully opaque. The selected chat has a narrow
gold edge over a 22% black fill. The composer keeps its dark backing for
readability. Desktop transparency also needs a transparent native
window and the shared Hyprland rule in `omarchy_configs`. The palette
works with the stock opaque window too.

## Floating messages in Codex Desktop, Grok Bot and Discord

[`chat.css`](chat.css) carries T3's pale gold sent text and white replies
to the other three apps. Only conversation text loses its bubble. The
composer, code, attachments, menus and navigation keep their own surfaces.
The wallpaper and its 45% tint stay unchanged.

Omarchy stages this stylesheet with the theme. The companion
[Omarchy configuration](https://github.com/LandMineDevelopment/omarchy_configs)
supplies the Codex Desktop and Grok Bot launchers and the Night Sky extension
for Discord in Brave. The launchers read the active Primary Space stylesheet
on launch. Night Sky needs its own bundled copy of both `chat.css` and
`backdrop.css`. The configuration checks both against its pinned revision.
On updates, quit and reopen the desktop apps, reload Night Sky and refresh
Discord. Installing the theme alone does not modify any application.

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

Night Sky handles controls inside web pages. Buttons, topic chips, menu
labels and avatars keep the site's own edges. Tab to a button to see its
gold focus ring. The ring follows the site's corner radius and defaults to
8px on an unstyled button. Text fields keep their thin gold outline.

On Monkeytype the words float over the wallpaper. Untyped letters use a
lighter gray with a subtle shadow, while the site controls the caret and
correct and incorrect letter colors.

After updating the [Night Sky extension](https://github.com/LandMineDevelopment/omarchy_configs),
reload it in `brave://extensions` and refresh open pages.

## Palette

- Background: `#262626`
- Foreground: `#e6e6e6`
- Active accent: `#ffcc66`
- Selection: `#404040`
- Error: `#e65c5c`

Licensed under the [MIT License](LICENSE).
