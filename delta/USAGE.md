# Orion for delta

## Requires
The Orion bat theme in bat's cache (see `../bat/USAGE.md`): delta loads syntax themes from it. Check:
```sh
delta --list-syntax-themes | grep Orion
```

## Install
Include the theme file from your git config:
```sh
git config --global --add include.path "$PWD/orion.gitconfig"
```
Settings live in the `[delta]` section, so they apply wherever delta runs: `git diff`, lazygit, `delta a b`.

## Enable delta as git pager (if not already)
```sh
git config --global core.pager delta
git config --global interactive.diffFilter "delta --color-only"
```

## Options
- Line numbers: add `line-numbers = true` under `[delta]` in `orion.gitconfig`. Their colors are already set.
- Side by side: `side-by-side = true`.

## Pif (light)
Include `pif.gitconfig` instead of `orion.gitconfig`. Not both: both set the same `[delta]` keys, last include wins. Needs the Pif bat theme.

## Uninstall
```sh
git config --global --unset include.path "$PWD/orion.gitconfig"
```
