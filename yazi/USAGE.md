# Orion for yazi

Two flavors: `orion.yazi` (dark) and `pif.yazi` (light). Code preview uses the bat themes through the `tmtheme.xml` links (`../../bat/*.tmTheme`), so keep this repo in place and link, do not copy.

## Install
1. Link the flavors:
   ```sh
   mkdir -p ~/.config/yazi/flavors
   ln -s ~/perso/orion-theme/yazi/orion.yazi ~/perso/orion-theme/yazi/pif.yazi ~/.config/yazi/flavors/
   ```
2. In `~/.config/yazi/theme.toml`:
   ```toml
   [flavor]
   dark  = "orion"
   light = "pif"
   ```
   Yazi picks one from the terminal dark/light mode at startup. For Orion only, set both to `"orion"`.
3. Restart yazi.

Keys in your own `theme.toml` override the flavor. Icons are not themed: yazi defaults stay.
Checked on yazi 25.5.31.

## Uninstall
Remove the two links and the `[flavor]` block.
