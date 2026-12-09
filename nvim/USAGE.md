# Orion for Neovim

Needs Neovim 0.10+ (truecolor, treesitter `@` captures). Tested on 0.12.

## Install
Add the `nvim` folder to the runtimepath, in `init.lua`:
```lua
vim.opt.rtp:prepend(vim.fn.expand('~/perso/orion-theme/nvim'))
vim.cmd.colorscheme('orion')
```
With lazy.nvim, as a local plugin:
```lua
{ dir = '~/perso/orion-theme/nvim', lazy = false, priority = 1000,
  config = function() vim.cmd.colorscheme('orion') end },
```

## Pif (light)
`:colorscheme pif`. Both live in the same folder.

## Update
Colors are in `lua/orion/palettes.lua`, highlight groups in `lua/orion/init.lua`. Reload with `:colorscheme orion`.

## Covers
Orion: transparent background (terminal color shows through, e.g. herdr void `#211b1e`). Pif: solid dawn-white `#fbf8fc`. Toggle with `transparent` in `palettes.lua`. Floats and popups keep a solid `bg_alt`.

Editor UI, legacy syntax, treesitter, LSP semantic tokens (via default links), diagnostics, diff, gitsigns, `:terminal` ANSI colors.

## AstroNvim
`astronvim/orion.lua` is a ready spec: adds the theme and sets it in astroui.
```sh
ln -s "$PWD/astronvim/orion.lua" ~/.config/nvim/lua/plugins/orion.lua
```
It overrides `colorscheme` from `astroui.lua` (lazy imports `plugins/*` by name, `orion` after `astroui`). Switch to light: set `colorscheme = "pif"` in the spec. Uninstall: delete the symlink.
