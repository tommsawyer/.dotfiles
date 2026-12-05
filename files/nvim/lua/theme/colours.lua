-- What nvim takes from outside its colorscheme, both variants: the backdrop of the picker (bar)
-- and the shades of added and removed lines, those of the diffs everywhere. Its palette is its
-- own theme's (lua/theme.lua, plugin/colorscheme.lua)
return {
  dark = {
    bar = "#1c1c1c",
    added_bg = "#25292f",
    removed_bg = "#321c1c",
  },
  light = {
    bar = "#e8d5c0",
    added_bg = "#d6d0cc",
    removed_bg = "#e8c8b8",
  },
}
