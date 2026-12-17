---@type vim.lsp.Config
return {
  settings = {
    gopls = {
      templateExtensions = { 'html', 'tmpl', 'gotmpl' },
      linksInHover = false,
    },
  },
}
