# Orion for eza

Needs an eza that reads `theme.yml` (checked on 0.23.5; 0.18.2 ignores it).

## Install
eza loads `$XDG_CONFIG_HOME/eza/theme.yml` (usually `~/.config/eza/theme.yml`), or `$EZA_CONFIG_DIR/theme.yml` when that variable is set. The file must be named `theme.yml`.

1. `mkdir -p ~/.config/eza`
2. `ln -s ~/perso/orion-theme/eza/orion.yml ~/.config/eza/theme.yml`
3. Run `eza -l --git`.

If colors look off, check `LS_COLORS` and `EZA_COLORS`: eza still parses them on top of the theme.

## Pif (light)
Same steps with `pif.yml`.

## Uninstall
`rm ~/.config/eza/theme.yml`
