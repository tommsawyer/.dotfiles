-- dark or light, as `theme light|dark` (~/.config/theme) left it in ~/.local/state/theme; read
-- once at startup, so a switch takes a restart. Colours of that style for the dim outside the
-- colorscheme: the spec files load before its palette is on rtp. Those come from theme/colours.lua,
-- the shades of the diffs of the whole setup among them; the rest nvim paints with the palette
-- of its own colorscheme
local f = io.open((vim.env.XDG_STATE_HOME or vim.env.HOME .. "/.local/state") .. "/theme")
local light = f ~= nil and f:read("l") == "light"
if f then
  f:close()
end
local colours = require("theme.colours")[light and "light" or "dark"]

return {
  light = light,
  -- bar: the picker backdrop
  bg_d = colours.bar,
  -- of the current one
  colours = colours,
}
