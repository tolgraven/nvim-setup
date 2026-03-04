local signs = {
    -- Error = "", -- codicon error
    -- Warn  = "",
    -- Hint  = "󰌶",
    -- Info  = "",
    Error = "✕",  -- multiplication X, thicker than ASCII
    Warn  = "!", 
    Hint  = "？",
    Info  = "ℹ",
}
-- alaa
vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = signs.Error,
      [vim.diagnostic.severity.WARN]  = signs.Warn,
      [vim.diagnostic.severity.HINT]  = signs.Hint,
      [vim.diagnostic.severity.INFO]  = signs.Info,
    },
  },
  underline = true,
  severity_sort = true,
})

require('config.lazy')

