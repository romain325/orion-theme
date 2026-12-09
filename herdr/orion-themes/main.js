// Toggles herdr between Orion (dark) and Pif (light). Herdr keeps one theme per
// appearance and has no command to switch appearance, so this flips
// settings.json's `appearance` (applied live), sets the theme pair, then closes.

import { View, div } from "gpui-kit";
import { appHome, checking, closeOverlay, props, readTextFile, writeTextFile } from "herdr";

const THEMES = { light: "pif", dark: "orion" };

const flipAppearance = async () => {
  const path = `${appHome()}/settings.json`;
  const text = await readTextFile(path);
  const settings = text ? JSON.parse(text) : {};
  settings.appearance = settings.appearance === "light" ? "dark" : "light";
  settings.theme = THEMES;
  await writeTextFile(path, JSON.stringify(settings, null, 2) + "\n", text);
};

export default class OrionThemes extends View {
  init() {
    if (checking()) return;
    flipAppearance().finally(() => closeOverlay(props().overlay));
  }

  render() {
    return div();
  }
}
