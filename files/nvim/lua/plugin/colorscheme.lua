local theme = require("theme")

return {
  "wtfox/jellybeans.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    -- the highlight groups the theme leaves to nvim / plugin defaults, or draws otherwise, in its
    -- palette (`p`: dark or light with `background`); the theme runs this after its own groups, on
    -- every load of it
    on_highlights = function(hl, p)
      -- the shades of added and removed lines, those of the diffs everywhere (theme/colours.lua)
      local shades = theme.colours

      local overrides = {
        -- dropbar: a band in the current window, plain background in the others, so splits show
        -- where the cursor is (the theme draws both flat)
        WinBar = { fg = p.grey, bg = p.grey_one },
        WinBarNC = { fg = p.grey, bg = p.background },
        -- breadcrumb separators: plain grey, not the italic of Comment they link to
        DropBarIconUISeparator = { fg = p.grey },
        DropBarIconUISeparatorNC = { fg = p.grey },
        -- dropbar menu (it has no frame, dropbar.lua) on the float background, a panel; the entry
        -- under the cursor on a quieter band (its icon follows it, dropbar.lua), the current one
        -- in blue bold text, not a PmenuSel band
        DropBarMenuNormalFloat = { fg = p.foreground, bg = p.float_bg },
        DropBarMenuHoverEntry = { bg = p.shuttle_grey },
        DropBarMenuCurrentContext = { fg = p.perano, bold = true },
        -- names in the menu as in nvim-tree: folders in the folder colour, files plain (dropbar.lua
        -- puts them in place of its DropBarKindDir / DropBarKindFile there, the bar keeps those)
        DropBarMenuKindDir = { fg = p.morning_glory },
        DropBarMenuKindFile = { fg = p.foreground },
        -- the status line nvim still draws under a window with another one below it (laststatus = 0):
        -- blank (statusline in options.lua) and on the editor background, just a gap; the theme
        -- puts it on a band
        StatusLine = { bg = p.background },
        StatusLineNC = { bg = p.background },
        -- indent guides quiet, on grey_one; the current scope: a guide a bit brighter than the rest
        IblIndent = { fg = p.grey_one, nocombine = true },
        IblScope = { fg = theme.light and p.grey or p.scorpion, nocombine = true },
        -- the window picker labels of the file tree look like flash labels (the theme's own)
        NvimTreeWindowPicker = "FlashLabel",
        OkMsg = { fg = p.highland }, -- messages in green, as ModeMsg by the theme
        -- gitsigns popups (,gb blame, ,gp hunk preview) paint their text pieces with NormalFloat;
        -- this window-local replacement (gitsigns.lua) keeps the text colour but puts it on the
        -- editor background
        GitSignsPopupFloat = { fg = p.foreground, bg = p.background },
        GitSignsAdd = { fg = p.hoki },     -- blue, as the added lines everywhere (delta); the theme: green
        GitSignsDelete = { fg = p.error }, -- red, as the removed lines everywhere; the theme: a dark brick
        GitSignsChange = { fg = p.goldenrod },
        -- ,gp hunk preview in the colours of the diffs everywhere, delta's: added lines on the blue
        -- shade, deleted on the red one, changed words on the emph shades — not the theme's own
        -- line backgrounds, and not the inverted TermCursor word blocks
        GitSignsAddPreview = { bg = shades.added_bg },
        GitSignsDeletePreview = { bg = shades.removed_bg },
        GitSignsAddInline = { bg = shades.added_emph },
        GitSignsDeleteInline = { bg = shades.removed_emph },
        GitSignsChangeInline = { fg = p.goldenrod, bg = p.grey_one },
        -- review.nvim comment lines in the same tint language as the diff: suggestion is an
        -- addition (blue), issue a deletion (red), note a neutral band, praise a whisper of green
        -- (the palette has no faint one: the background with a fifth of its green)
        ReviewNoteLine = { bg = p.grey_three },
        ReviewSuggestionLine = { bg = shades.added_bg },
        ReviewIssueLine = { bg = shades.removed_bg },
        ReviewPraiseLine = { bg = theme.light and "#cfcbad" or "#2f3326" },
      }
      for group, highlight in pairs(overrides) do
        hl[group] = highlight
      end
    end,
  },
  config = function(_, opts)
    -- the options go before the colorscheme loads
    vim.o.background = theme.light and "light" or "dark" -- dark or light is `background`
    require("jellybeans").setup(opts)
    vim.cmd.colorscheme("jellybeans")
  end,
}
