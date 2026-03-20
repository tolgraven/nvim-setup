local signs = {
    -- Error = "", -- codicon error
    -- Warn  = "",
    -- Hint  = "󰌶",
    -- Info  = "",
    Error = "🔺",  --"Ⓧ ",  --"✕",  -- multiplication X, thicker than ASCII
    Warn  = "⚠️",    --"❕",
    Hint  = "🔘",
    Info  = "🔷",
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
    priority = 1
  },
  underline = true,
  severity_sort = true,
})

vim.g.fennel_lua_version = "5.1"
vim.g.fennel_use_luajit = jit and 1 or 0

require('config.lazy') -- make actual init

require('config.treesitter')
