-- snippets are not in the menu: <C-y> expands the one whose trigger is typed right before the cursor
-- (vim.snippet does the expanding), and takes the menu item when there is no such snippet
local snippets ---@type table

---@param cmp { hide: fun() } blink.cmp passes itself
---@return boolean? true: a snippet is about to expand
local function expand_snippet(cmp)
  if vim.fn.mode() ~= 'i' then return end

  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local typed = vim.api.nvim_get_current_line():sub(1, col)

  -- the same friendly-snippets the menu used to show
  snippets = snippets or require('blink.cmp.sources.snippets').new({})
  local item
  ---@type blink.cmp.Context
  local context = { id = 0, cursor = { row, col }, bounds = { start_col = 0 }, get_line = vim.api.nvim_get_current_line }
  snippets:get_completions(context, function(response)
    for _, candidate in ipairs(response.items) do
      local trigger = candidate.label
      -- the whole trigger is typed and no word character hangs on to its left
      if typed:sub(- #trigger) == trigger and not typed:sub(- #trigger - 1, - #trigger - 1):match('[%w_]') then
        -- the longest one wins: in `###` the trigger is `###`, not `#`
        if not item or #trigger > #item.label then item = candidate end
      end
    end
  end)
  if not item then return end

  cmp.hide()
  vim.schedule(function()
    vim.api.nvim_buf_set_text(0, row - 1, col - #item.label, row - 1, col, { '' })
    vim.api.nvim_win_set_cursor(0, { row, col - #item.label })
    vim.snippet.expand(item.insertText)
  end)
  return true
end

return {
  'saghen/blink.cmp',
  dependencies = 'rafamadriz/friendly-snippets',
  version = '*',
  event = { 'InsertEnter', 'CmdlineEnter' }, -- files load it earlier through lspconfig
  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    keymap = {
      preset = 'default',
      ['<C-y>'] = { expand_snippet, 'select_and_accept', 'fallback' },
    },
    sources = {
      default = { 'lsp', 'path' },
    },

    completion = {
      menu = { border = 'none' }, -- just the background, not the global winborder
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 500,
        window = {
          border = 'single',
        },
      },
    },

    signature = { enabled = true, window = { border = 'single' } },
  },
}
