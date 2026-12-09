# Orion for Fumadocs

One file, both modes: Pif in light mode, Orion in dark mode (`.dark`, set by Fumadocs' theme toggle).
Built against fumadocs-ui 16.20 (Tailwind CSS v4 only). Variable list copied from `fumadocs-ui/css/lib/default-colors.css`.

## Install
1. Copy `orion.css` next to your app's global CSS (e.g. `app/orion.css`). Copy, not symlink: its `@import 'fumadocs-ui/...'` resolves from `node_modules` near the file.
2. In the global CSS, replace the color preset line:
   ```css
   @import 'tailwindcss';
   @import './orion.css'; /* was: @import 'fumadocs-ui/css/neutral.css'; */
   @import 'fumadocs-ui/css/preset.css';
   ```
3. Restart the dev server.

## Only one mode
- Orion only: force dark with `<RootProvider theme={{ forcedTheme: 'dark' }}>`.
- Pif only: `forcedTheme: 'light'`.

## Code blocks
Syntax colors come from Shiki (default `github-light` / `github-dark`), not `orion.css`. Use the [shiki port](../shiki/USAGE.md) themes in `source.config.ts`:
```ts
import orion from '<path to>/shiki/orion.json' with { type: 'json' }
import pif from '<path to>/shiki/pif.json' with { type: 'json' }

export default defineConfig({
  mdxOptions: { rehypeCodeOptions: { themes: { light: pif, dark: orion } } },
})
```

## Uninstall
Put back `@import 'fumadocs-ui/css/neutral.css';`, delete `orion.css`.
