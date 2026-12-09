# Orion theme

Dark palette from the Orion nebula: violet dust, blue reflection, pink hydrogen.

- `palette.json`: source of truth (base, extended, UI roles, ANSI 16 by name).
- `palette.css`: same as CSS custom properties.
- `palette-pif.json` / `palette-pif.css`: Pif, the light variant (see below).

## Base
| Name | Hex |
|---|---|
| Void | #211b1e |
| Dust lane | #433a4a |
| Smoke violet | #5b5371 |
| Veil lilac | #8277a5 |
| Reflection blue | #2f608e |
| Trapezium blue | #368ec4 |
| Mauve dusk | #853b53 |
| Rose gas | #a84a75 |
| Hydrogen pink | #e671ae |
| Core blush | #e0a5d0 |

## Extended
Added for text and semantic colors (red, green, yellow, cyan missing from base).

| Name | Hex | Use |
|---|---|---|
| Starlight | #ece4f2 | foreground |
| Nebula mist | #b9aec9 | muted text |
| Ember red / Flare red | #d9566f / #f07c94 | error, ANSI red |
| Oxygen green / Aurora green | #7fae8e / #a3d1b0 | success, ANSI green |
| Sulfur gold / Corona gold | #d6a96b / #f0c890 | warning, ANSI yellow |
| Ion cyan / Comet cyan | #4fa8b8 / #86cfdb | info, ANSI cyan |
| Nova blue | #6fb4e0 | ANSI bright blue |

## Pif (light variant)
Orion on a white sky. Same hues, darkened so text keeps WCAG AA (4.5:1) on `dawn-white`; bright ANSI ~3.5:1.
Reuses Orion names where the hex is the same (smoke-violet, veil-lilac, nebula-mist, reflection-blue, trapezium-blue, mauve-dusk, ember-red).

| Name | Hex | Use |
|---|---|---|
| Dawn white | #fbf8fc | background |
| Pearl | #efe8f3 | surface |
| Lilac haze | #ddd2e8 | border, selection |
| Night ink | #2a2230 | foreground, ANSI black |
| Ash violet | #625873 | muted text |
| Hydrogen deep / Rose flare | #c2357e / #d4559a | accent, ANSI magenta |
| Garnet / Ember red | #c23652 / #d9566f | error, ANSI red |
| Moss / Fern | #3d7a50 / #4f9064 | success, ANSI green |
| Ochre / Amber | #94661c / #ad7a26 | warning, ANSI yellow |
| Teal / Lagoon | #237a88 / #2f8fa0 | info, ANSI cyan |

ANSI white (7, 15) are mid violets (veil-lilac, nebula-mist), not white, so "white" text stays visible.

## Ports
Each folder has a `USAGE.md` with setup steps.

- [herdr](herdr/USAGE.md): `herdr/orion.json`, `herdr/pif.json`, palette switcher mod `herdr/orion-themes/`
- [lazygit](lazygit/USAGE.md): `lazygit/orion.yml`, `lazygit/pif.yml`
- [bat](bat/USAGE.md): `bat/Orion.tmTheme`, `bat/Pif.tmTheme`
- [delta](delta/USAGE.md): `delta/orion.gitconfig`, `delta/pif.gitconfig` (needs bat port)
- [nvim](nvim/USAGE.md): `:colorscheme orion` / `:colorscheme pif`, folder `nvim/` on the runtimepath
- [eza](eza/USAGE.md): `eza/orion.yml`, `eza/pif.yml` (link as `~/.config/eza/theme.yml`)
- [kitty](kitty/USAGE.md): `kitty/Orion.conf`, `kitty/Pif.conf`, apply with `kitten themes Orion`
- [fumadocs](fumadocs/USAGE.md): `fumadocs/orion.css` (Pif light + Orion dark), replaces the `neutral.css` preset
- [shiki](shiki/USAGE.md): `shiki/orion.json`, `shiki/pif.json`
- [claude-code](claude-code/USAGE.md): `claude-code/orion.json`, `claude-code/pif.json`, pick with `/theme`
- [yazi](yazi/USAGE.md): flavors `yazi/orion.yazi`, `yazi/pif.yazi` (code preview needs bat port)
