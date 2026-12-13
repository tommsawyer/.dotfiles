-- snippets are in the menu only when their trigger is typed out whole (then on top of the list):
-- 'fun' shows none, 'func' puts one on top, and <C-y> accepts it like any other menu item
return {
  'saghen/blink.cmp',
  dependencies = 'rafamadriz/friendly-snippets',
  version = '*',
  event = { 'InsertEnter', 'CmdlineEnter' }, -- files load it earlier through lspconfig
  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    fuzzy = {
      -- exact matches always first, then the default score and LSP sort_text
      sorts = { 'exact', 'score', 'sort_text' },
    },
    sources = {
      -- treesitter tells where the cursor is: path in strings, words from visible
      -- buffers + path in comments, lsp in code; no parser — lsp + path as before.
      -- parse() first: blink fires on the keystroke, the highlighter parses later
      default = function()
        local ok, node = pcall(function()
          local parser = vim.treesitter.get_parser(0)
          parser:parse()
          local row, col = unpack(vim.api.nvim_win_get_cursor(0))
          row = row - 1
          local function node_at(c)
            return parser:named_node_for_range({ row, c, row, c }, { ignore_injections = false })
          end
          -- the character to the left of the cursor says where the typing is:
          -- node ends are exclusive, so at the end of a comment line the cursor
          -- is already past the comment
          return col > 0 and node_at(col - 1) or node_at(col)
        end)
        if not ok or not node then return { 'lsp', 'snippets', 'path' } end
        while node do
          local t = node:type()
          if t:find('string') then return { 'path' } end
          if t:find('comment') then return { 'buffer', 'path' } end
          -- ${...} in a template literal is code
          if t:find('interpol') or t == 'template_substitution' then break end
          node = node:parent()
        end
        return { 'lsp', 'snippets' }
      end,
      providers = {
        -- keywords (if, for, def) only clutter the menu
        lsp = {
          transform_items = function(_, items)
            local keyword = require('blink.cmp.types').CompletionItemKind.Keyword
            return vim.tbl_filter(function(item) return item.kind ~= keyword end, items)
          end,
        },
        -- in the menu only when the trigger is typed out whole: 'fun' shows no snippets,
        -- 'func' puts one on top, where <C-y> takes it. should_show_items, not
        -- transform_items: it runs on every keystroke, while transform_items runs
        -- once per context and would freeze the filter at the first letter
        snippets = {
          score_offset = 15,
          should_show_items = function(ctx, items)
            local keyword = ctx.get_keyword()
            for _, item in ipairs(items) do
              if item.label == keyword then return true end
            end
            return false
          end,
        },
        buffer = { min_keyword_length = 2 }, -- in comments: no menu on the first letter
      },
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
