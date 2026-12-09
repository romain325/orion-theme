# Orion for herdr

## Install
```sh
cp orion.json ~/.config/herdr-app/themes/orion.json
```
Copy, not symlink: herdr may rewrite theme files it upgrades.

## Enable
Pick one:
- Theme picker in herdr: choose `orion`. Overrides any layout, stays on that layout.
- Default for layouts that set no theme: in `~/.config/herdr-app/settings.json` add
  ```json
  "theme": "orion"
  ```
- One layout only: in `~/.config/herdr-app/layouts/<name>.json`, root node, set `"theme": "orion"`.

## Update
Edit `orion.json` here, copy again. Panel colors derive from `background`, `foreground`, `selection`, `ansi`; `colors` overrides them by name (`accent`, `border`, `muted`, ...).

## Pif (light)
Copy `pif.json` too (same folder). Herdr keeps one theme per appearance: in settings.json
```json
"theme": { "light": "pif", "dark": "orion" }
```
`appearance` (`"light"` / `"dark"`, absent: the system's) picks which one shows.

Programs that hard-code dark colors (lazygit, delta, Claude Code dark theme) get light text on Pif. Fix in settings.json: `"minimum_contrast": 3` (text under 3:1 becomes near-black or near-white).

## Switch from the command palette
Herdr has no command to change appearance. `orion-themes/` is a mod that flips settings.json `appearance` and sets the pair above.
```sh
mkdir -p ~/.config/herdr-app/mods/orion-themes
cp orion-themes/mod.json orion-themes/main.js ~/.config/herdr-app/mods/orion-themes/
herdr-app check ~/.config/herdr-app/mods/orion-themes
```
Palette (`ctrl-shift-p`), type `theme`: "Theme: toggle Orion (dark) / Pif (light)".

## Uninstall
Remove `"theme": "orion"` from settings.json, delete `~/.config/herdr-app/themes/orion.json`.
