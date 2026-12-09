# Orion for lazygit

## Install
lazygit reads one config file, so the theme is merged into it.

1. Open `~/.config/lazygit/config.yml` (`lazygit --print-config-dir` shows the folder).
2. Copy the `theme:` block from `orion.yml` under the top-level `gui:` key. Create `gui:` if missing; do not add a second one.
3. Restart lazygit.

Alternative without editing your config: lazygit merges several files listed in `LG_CONFIG_FILE`, later ones win:
```sh
export LG_CONFIG_FILE="$HOME/.config/lazygit/config.yml,$HOME/perso/orion-theme/lazygit/orion.yml"
```

## Diffs
Diff colors come from the diff pager, not this theme. For Orion diffs set delta as pager (see `../delta/USAGE.md`):
```yaml
git:
  diffRenderers:
    - colorArg: always
      command: delta --dark --paging=never
```
Key checked on lazygit 0.66 (`lazygit --config` prints all defaults).

## Pif (light)
Same steps with `pif.yml`. For diffs use `delta --light --paging=never` and the Pif delta file.

## Uninstall
Delete the `gui.theme` block from config.yml.
