-- What nvim takes from outside its colorscheme, both variants: the backdrop of the picker (bar)
-- and the shades of added and removed lines, those of the diffs everywhere. Its palette is its
-- own theme's (lua/theme.lua, plugin/colorscheme.lua)
return {
  dark = {
    bar = "#1c1c1c",
    added_bg = "#25292f",
    added_emph = "#353c48",
    removed_bg = "#321c1c",
    removed_emph = "#4f2323",
  },
  light = {
    bar = "#e8d5c0",
    added_bg = "#d6d0cc",
    added_emph = "#b8bac5",
    removed_bg = "#e8c8b8",
    removed_emph = "#dcab9d",
  },
}
