# Orion for kitty

## Install
1. Link the themes into kitty's themes folder:
   ```sh
   mkdir -p ~/.config/kitty/themes
   ln -s ~/perso/orion-theme/kitty/Orion.conf ~/perso/orion-theme/kitty/Pif.conf ~/.config/kitty/themes/
   ```
2. Apply: `kitten themes Orion` (or `kitten themes` and pick it interactively).
   This writes `current-theme.conf` and includes it from `kitty.conf`.

Alternative without the kitten: add `include ~/perso/orion-theme/kitty/Orion.conf` to `kitty.conf`, then reload with `ctrl+shift+f5`.

## Follow OS dark/light (kitty 0.38+)
Run `kitten themes`, pick Orion, save as "dark". Pick Pif, save as "light" (GNOME: "no-preference"). Restart kitty.

## Pif (light)
Same steps with `Pif`.

## Uninstall
Remove the two links and run `kitten themes Default`.
