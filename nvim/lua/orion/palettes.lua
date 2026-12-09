-- Hex values from ../../../palette.json and palette-pif.json; syntax roles match the bat port.
-- bg_alt, diff_* and search are derived tints, same as bat and delta ports.
return {
  orion = {
    background = 'dark',
    transparent = true,
    bg = '#211b1e', bg_alt = '#2e2630', surface = '#433a4a', border = '#5b5371', selection = '#5b5371',
    fg = '#ece4f2', muted = '#b9aec9', dim = '#8277a5',
    accent = '#e671ae', accent_alt = '#368ec4',
    error = '#d9566f', warning = '#d6a96b', success = '#7fae8e', info = '#4fa8b8',
    comment = '#8277a5', string = '#7fae8e', escape = '#4fa8b8', constant = '#d6a96b',
    keyword = '#e671ae', operator = '#86cfdb', func = '#6fb4e0', type = '#e0a5d0',
    parameter = '#f0c890', builtin = '#f07c94', punctuation = '#b9aec9', property = '#368ec4',
    search = '#2f608e', diff_add = '#24332a', diff_delete = '#3a1f2b', diff_change = '#262b3d', diff_text = '#2f608e',
    ansi = {
      '#433a4a', '#d9566f', '#7fae8e', '#d6a96b', '#368ec4', '#e671ae', '#4fa8b8', '#b9aec9',
      '#8277a5', '#f07c94', '#a3d1b0', '#f0c890', '#6fb4e0', '#e0a5d0', '#86cfdb', '#ece4f2',
    },
  },
  pif = {
    background = 'light',
    bg = '#fbf8fc', bg_alt = '#f3eef6', surface = '#efe8f3', border = '#ddd2e8', selection = '#ddd2e8',
    fg = '#2a2230', muted = '#625873', dim = '#8277a5',
    accent = '#c2357e', accent_alt = '#2f608e',
    error = '#c23652', warning = '#94661c', success = '#3d7a50', info = '#237a88',
    comment = '#8277a5', string = '#3d7a50', escape = '#2f8fa0', constant = '#94661c',
    keyword = '#c2357e', operator = '#237a88', func = '#2f608e', type = '#853b53',
    parameter = '#ad7a26', builtin = '#c23652', punctuation = '#625873', property = '#368ec4',
    search = '#cfe0ef', diff_add = '#e4f1e7', diff_delete = '#f9e3e8', diff_change = '#eaf1f8', diff_text = '#cfe0ef',
    ansi = {
      '#2a2230', '#c23652', '#3d7a50', '#94661c', '#2f608e', '#c2357e', '#237a88', '#8277a5',
      '#5b5371', '#d9566f', '#4f9064', '#ad7a26', '#368ec4', '#d4559a', '#2f8fa0', '#b9aec9',
    },
  },
}
