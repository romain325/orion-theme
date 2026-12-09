# Orion for bat

## Install
```sh
mkdir -p "$(bat --config-dir)/themes"
ln -sf "$PWD/Orion.tmTheme" "$(bat --config-dir)/themes/Orion.tmTheme"
bat cache --build
bat --list-themes | grep -x Orion
```
On Debian/Ubuntu the binary may be `batcat`.

## Enable
Pick one:
- Default: add `--theme="Orion"` to the file shown by `bat --config-file`.
- Env var: `export BAT_THEME="Orion"`.
- Once: `bat --theme=Orion file`.

## Update
Edit `Orion.tmTheme`, then `bat cache --build` again. bat reads the cache, not the file.

## Pif (light)
Same steps with `Pif.tmTheme` and theme name `Pif`. Both can sit in the themes folder.

## Uninstall
Remove the `--theme` line, delete the symlink, `bat cache --build`.
