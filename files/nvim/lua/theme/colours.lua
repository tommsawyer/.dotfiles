-- What nvim takes from outside its colorscheme, both variants: the backdrop of the picker (bar)
-- and the shades of added and removed lines, those of the diffs everywhere. Its palette is its
-- own theme's (lua/theme.lua, plugin/colorscheme.lua)
return {
  dark = {
    bar = "#141617",
    added_bg = "#2b3535",
    added_emph = "#3a4b48",
    removed_bg = "#3c2b2b",
    removed_emph = "#5b3635",
  },
  light = {
    bar = "#f3eac7",
    added_bg = "#dee1c9",
    added_emph = "#c3cdbb",
    removed_bg = "#f1dbc2",
    removed_emph = "#e8c2ad",
  },
}
