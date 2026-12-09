# Orion for Shiki

`orion.json` (dark) and `pif.json` (light): TextMate themes in Shiki's JSON format, converted from the bat port (`bat/*.tmTheme`), same scopes and colors.
Tested with shiki 4.6.

## Use
Pass the parsed JSON objects as themes, refer to them by `name` (`orion`, `pif`):
```ts
import { createHighlighter } from 'shiki'
import orion from './orion.json' with { type: 'json' }
import pif from './pif.json' with { type: 'json' }

const highlighter = await createHighlighter({ themes: [orion, pif], langs: ['ts'] })
const html = highlighter.codeToHtml(code, { lang: 'ts', themes: { light: 'pif', dark: 'orion' } })
```
One mode only: `{ theme: 'orion' }` instead of `themes`.

With `themes`, colors for the dark one land in `--shiki-dark*` CSS variables. Switch them with CSS, see Shiki's "Dual themes" guide.

## Update
Edit the bat tmTheme first, then mirror the change here (or edit both by hand). No build step.
