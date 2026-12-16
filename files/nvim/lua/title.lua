-- The title of the nvim window: the file with the icon that the file tree and the pickers draw for
-- it (" main.go"). tmux takes the title for its tab (tmux.conf)
local devicons = require("nvim-web-devicons")

local M = {}

-- The icon of the file of buffer `buf` (the current one by default), the way the pickers and dropbar
-- look it up: by file name and extension, by filetype when that finds nothing (a file without one,
-- like zshrc). nvim-web-devicons keeps the tables apart, and they do not always agree: markdown has
-- one glyph as the extension `md` and another as the filetype. Nil without an icon
local function icon(buf)
  local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(buf or 0), ":t")
  if name == "" then return end
  local found = devicons.get_icon(name, vim.fn.fnamemodify(name, ":e"), { default = false })
  if not found then found = devicons.get_icon_by_filetype(vim.bo[buf or 0].filetype) end
  return found
end

-- The title of the current buffer; "[No Name]" for a buffer without a name, as nvim's own title has
-- it: nvim writes no empty title, a terminal would keep the previous one. The tmux tab takes
-- "[No Name]" as no title and says "nvim" (tmux.conf)
function M.string()
  local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":t")
  if name == "" then return "[No Name]" end
  local found = icon()
  return found and found .. " " .. name or name
end

return M
