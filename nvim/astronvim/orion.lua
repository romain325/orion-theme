-- AstroNvim spec: symlink to ~/.config/nvim/lua/plugins/orion.lua
-- Lazy imports plugins/* sorted by name, so this colorscheme overrides the one in astroui.lua.
---@type LazySpec
return {
  { dir = "~/perso/orion-theme/nvim", name = "orion", lazy = false, priority = 1000 },
  { "AstroNvim/astroui", opts = { colorscheme = "orion" } }, -- "pif" for light
}
