# Orion for Claude Code

Custom themes for the Claude Code terminal UI (`~/.claude/themes/<slug>.json`). Only colors Claude Code's own UI, not the terminal.

## Install
1. Link the themes into Claude Code's themes folder:
   ```sh
   mkdir -p ~/.claude/themes
   ln -s ~/perso/orion-theme/claude-code/orion.json ~/perso/orion-theme/claude-code/pif.json ~/.claude/themes/
   ```
2. If `~/.claude/themes` did not exist before, restart Claude Code once.
3. Run `/theme`, pick `Orion` (or `Pif`). Stored as `custom:orion`.

## Update
Edit the json here. Claude Code watches the folder and reloads.

## Notes
- Unlisted tokens fall through to `base` (`dark` / `light`). Orange tokens are remapped to pink and lilac (palette has no orange).
- Token list: https://code.claude.com/docs/en/terminal-config.md#create-a-custom-theme

## Uninstall
Remove the two links, pick another theme in `/theme`.
