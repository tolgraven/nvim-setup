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



local animate = require('mini.animate')
animate.setup({
    cursor = {
      enable = true, -- Whether to enable this animation
      timing = animate.gen_timing.linear({ duration = 80, unit = 'total' }),
      path = animate.gen_path.line({
        predicate = function() return true end,
      }),
    },
    scroll = {
      enable = true, -- Whether to enable this animation
      timing = animate.gen_timing.linear({ duration = 120, unit = 'total' }),
    },
    resize = {
      enable = true, -- Whether to enable this animation
      timing = animate.gen_timing.linear({ duration = 120, unit = 'total' }),
    },
    open = {
      enable = true, -- Whether to enable this animation
      timing = animate.gen_timing.linear({ duration = 150, unit = 'total' }),
    },
    close = {
      enable = true, -- Whether to enable this animation
      timing = animate.gen_timing.linear({ duration = 150, unit = 'total' }),
    },
})

  -- Set up nvim-cmp.
local cmp = require'cmp'
local lspkind = require'lspkind'

cmp.setup({
    snippet = {
      -- REQUIRED - you must specify a snippet engine
      expand = function(args)
        vim.snippet.expand(args.body) -- For native neovim snippets (Neovim v0.10+)
      end,
    },
    window = {
      completion = cmp.config.window.bordered(),
      documentation = cmp.config.window.bordered(),
    },
    
   formatting = {
     format = function(entry, vim_item)
       -- Optionally mark duplicates
       if vim_item then
         vim_item.dup = 0 -- 0 = never duplicate, 1 = allow
       end
       return lspkind.cmp_format({
         mode = 'symbol_text', -- show only symbol annotations
         maxwidth = 80, -- prevent the popup from showing more than provided characters (e.g 50 will not show more than 50 characters)
                         -- can also be a function to dynamically calculate max width such as 
                         -- maxwidth = function() return math.floor(0.45 * vim.o.columns) end,
         ellipsis_char = '...', -- when popup menu exceed maxwidth, the truncated part would show ellipsis_char instead (must define maxwidth first)
         show_labelDetails = true, -- show labelDetails in menu. Disabled by default

         -- The function below will be called before any actual modifications from lspkind
         -- so that you can provide more controls on popup customization. (See [#30](https://github.com/onsails/lspkind-nvim/pull/30))
         before = function (inner_entry, inner_vim_item)
             return inner_vim_item
         end
       })(entry, vim_item)
     end,
   },
 
  sorting = {
    comparators = {
      cmp.config.compare.priority,
      cmp.config.compare.offset,
      cmp.config.compare.exact,
      cmp.config.compare.score,
      function(entry1, entry2)
        -- Custom de-duplication by label
        if entry1.completion_item.label == entry2.completion_item.label then
          return false
        end
      end,
      cmp.config.compare.kind,
      cmp.config.compare.sort_text,
      cmp.config.compare.length,
      cmp.config.compare.order,
    },
  },


    mapping = cmp.mapping.preset.insert({
      ['<C-b>'] = cmp.mapping.scroll_docs(-4),
      ['<C-f>'] = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.abort(),
      -- ['<Esc>'] = cmp.mapping.abort(),
      ['<Esc>'] = function(fallback)
         if cmp.visible() then
           cmp.mapping.abort()
           require("copilot.suggestion").dismiss()
           fallback()
         else
           require("copilot.suggestion").dismiss()
           fallback()
         end
       end,
      -- ['<CR>'] = cmp.mapping.confirm({ behavior = cmp.ConfirmBehavior.Replace, select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
      ['<CR>'] = cmp.mapping(function(fallback)
        if cmp.visible() and cmp.get_active_entry() then
            -- cmp.confirm({ behavior = cmp.ConfirmBehavior.Replace, select = true })
            cmp.confirm({ behavior = cmp.ConfirmBehavior.Replace })
        else
            fallback()
        end
    end, { 'i', 's' }),
    ['<C-l>'] = cmp.mapping(function(fallback)
        if cmp.visible() then
          return cmp.complete_common_string()
        end
        fallback()
      end, { 'i', 'c' }),
      ['<Tab>'] = function(fallback)
        if cmp.visible() then
          cmp.select_next_item({ behavior = cmp.SelectBehavior.Select })
        --elseif vim.snippet.expandable_or_jumpable() then
        --  vim.snippet.expand(args.body)
        else
          fallback()
        end
      end,
      ['<S-Tab>'] = function(fallback)
        if cmp.visible() then
          cmp.select_prev_item({ behavior = cmp.SelectBehavior.Select })
        elseif vim.snippet.jumpable(-1) then
          vim.snippet.jump(-1)
        else
          fallback()
        end
      end,
     }),
    sources = cmp.config.sources({
        { name = "copilot" },
        { name = 'lazydev'},
        { name = 'nvim_lsp' },
        { name = 'conjure' },
        { name = 'path' },
    },
        --{ name = 'tmux',
        --   option = {
        --     -- Source from all panes in session instead of adjacent panes
        --     all_panes = true,

        --     -- Completion popup label
        --     label = '[tmux]',

        --     -- Trigger character
        --     trigger_characters = { '.' },

        --     -- Specify trigger characters for filetype(s)
        --     -- { filetype = { '.' } }
        --     trigger_characters_ft = {},

        --     -- Keyword patch mattern
        --     keyword_pattern = [[\w\+]],

        --     -- Capture full pane history
        --     -- `false`: show completion suggestion from text in the visible pane (default)
        --     -- `true`: show completion suggestion from text starting from the beginning of the pane history.
        --     --         This works by passing `-S -` flag to `tmux capture-pane` command. See `man tmux` for details.
        --     capture_history = true,
        --   }
        --},
     {
        { name = 'buffer' },
      })
  })
-- If you want insert `(` after select function or method item
local cmp_autopairs = require('nvim-autopairs.completion.cmp')
cmp.event:on(
    'confirm_done',
    cmp_autopairs.on_confirm_done()
)

--cmp.event:on("menu_opened", function()
--    vim.b.copilot_suggestion_hidden = true
--end)
--
--cmp.event:on("menu_closed", function()
--    vim.b.copilot_suggestion_hidden = false
--end)

   -- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
  cmp.setup.cmdline({ '/', '?' }, { mapping = cmp.mapping.preset.cmdline(), sources = { { name = 'buffer' }
    }
  })

  -- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
  cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
      { name = 'path' }
    }, {
      { name = 'cmdline' }
    }),
    matching = { disallow_symbol_nonprefix_matching = false }
  })

  -- Set up lspconfig.
  --local capabilities = require('cmp_nvim_lsp').default_capabilities()
  local capabilities = vim.lsp.protocol.make_client_capabilities()
  capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)

  -- 2. Restrict to only UTF-16 so every server picks the same encoding
  capabilities.general = capabilities.general or {}
  capabilities.general.positionEncodings = { "utf-16" }     -- only UTF-16

  capabilities.textDocument.completion.completionItem.snippetSupport = true
  capabilities.textDocument.completion.completionItem.resolveSupport = {
      properties = { "documentation", "detail", "additionalTextEdits" },
    }

    -- a function that finds your true project root
    local function get_python_root(fname)
        -- look for these files/dirs in parent chain
        if type(fname) ~= "string" then
            fname = vim.api.nvim_buf_get_name(0)
        end
        local patterns = {
            'pyproject.toml',
            "pyrightconfig.json",
            'setup.py',
            'setup.cfg',
            'requirements.txt',
            '.git',
        }
        --return function(fname)
            return vim.fs.find(patterns, { upwards = true, path = fname })
            -- fallback to the file’s directory if nothing else matches
            or vim.fs.dirname(fname)
        --end
    end


  -- Replace <YOUR_LSP_SERVER> with each lsp server you've enabled.
  -- vim.lsp.config['jedi_language_server'].setup {
  --   capabilities = capabilities
  -- }

  -- local on_attach = function(client, bufnr)
  --   if client.name == 'ruff_lsp' then
  --    -- Disable hover in favor of Pyright
  --    client.server_capabilities.hoverProvider = false
  --   end
  -- end

  vim.lsp.config('ruff', {
      -- on_attach = on_attach,
      capabilities = capabilities,
      cmd = { 'ruff'},
      --root_markers = { 'pyproject.toml' },
      root_dir = get_python_root,
      --init_options = {
      --  --configuration = "~/CODE/engrate/pyproject.toml",
      filetypes = {'python'},
      --  -- configurationPreference = "editorFirst"
      --}
  })
  vim.lsp.enable('ruff')
  vim.lsp.config('pyright', {
    -- on_attach = on_attach,
    capabilities = capabilities,
    cmd = { 'pyright'},
    -- root_dir = function()
    --   return vim.fn.getcwd()
    -- end,
    --root_markers = { 'pyproject.toml' },
    root_dir = get_python_root,
    filetypes = {'python'},
    settings = {
      pyright = {
        -- Using Ruff's import organizer
        disableOrganizeImports = true,
      },
      python = {
        pythonPath = vim.fn.getcwd() .. "/.venv/bin/python",
        venvPath   = vim.fn.getcwd(),
        venv       = ".venv",
        analysis = {
          -- Ignore all files for analysis to exclusively use Ruff for linting
          -- ignore = { '*' },
          diagnosticMode = "workspace",
        },
      },
   },
 })
  vim.lsp.enable('pyright')
  --require("dap-python").setup("uv")
  -- vim.lsp.config.pylsp.setup({
  --   -- on_attach = on_attach,
  --   settings = {},
  --   capabilities = capabilities,
  -- })
  vim.lsp.config('clojure_lsp', {
    capabilities = capabilities,
    cmd = { vim.fn.exepath('clojure-lsp') },
    filetypes = { 'clojure' },
    root_dir = vim.fs.root(0, { 'deps.edn', 'project.clj', 'shadow-cljs.edn', '.git' }),
  })
  vim.lsp.enable('clojure_lsp')

  
vim.lsp.config('luals', {
    -- Command and arguments to start the server.
    cmd = { 'lua-language-server' },

    -- Filetypes to automatically attach to.
    filetypes = { 'lua' },

    -- Sets the "root directory" to the parent directory of the file in the
    -- current buffer that contains either a ".luarc.json" or a
    -- ".luarc.jsonc" file. Files that share a root directory will reuse
    -- the connection to the same LSP server.
    -- Nested lists indicate equal priority, see |vim.lsp.Config|.
    root_markers = { { '.luarc.json', '.luarc.jsonc' }, '.git', "lua/" },

    -- Specific settings to send to the server. The schema for this is
    -- defined by the server. For example the schema for lua-language-server
    -- can be found here https://raw.githubusercontent.com/LuaLS/vscode-lua/master/setting/schema.json
    settings = {
        Lua = {
            diagnostics = { globals = { 'vim', 'hs' } },
            runtime = {
                version = 'LuaJIT',
            },
            workspace = {
                library = {"/Users/tol/.hammerspoon/Spoons/EmmyLua.spoon/annotations",
                          vim.api.nvim_get_runtime_file("", true)},
                checkThirdParty = false,
            }
        }
    }
})
vim.lsp.enable('luals')
-- vim.lsp.enable('fennel_ls')
-- 
local fennel_ls = (
    vim.fn.exepath("fennel-ls") ~= ""
    and vim.fn.exepath("fennel-ls"))
    or ((vim.fn.system("brew --prefix fennel-ls"):gsub("%s+$", "")) .. "/bin/fennel-ls")

vim.lsp.config("fennel_ls", {
  cmd = { fennel_ls },
  capabilities = capabilities,
  filetypes = { "fennel" },
  root_markers = { "flsproject.fnl", ".git" },
})
vim.lsp.enable("fennel_ls")

 -- Bash Language Server
 vim.lsp.config('bashls', {
   capabilities = capabilities,
   cmd = { 'bash-language-server', 'start' },
   filetypes = { 'sh', 'bash' },
   root_markers = { '.git' },
 })
 vim.lsp.enable('bashls')
 
 -- Clangd (C/C++)
 vim.lsp.config('clangd', {
   capabilities = capabilities,
   cmd = { 'clangd', '--background-index' },
   filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda', 'proto' },
   root_markers = { 'compile_commands.json', 'compile_flags.txt', '.git' },
 })
 vim.lsp.enable('clangd')
 -- Rust-analyzer (Rust)
 vim.lsp.config('rust-analyzer', {
   capabilities = capabilities,
   cmd = { 'rust-analyzer' },
   filetypes = { 'rust' },
   root_markers = { 'Cargo.toml', '.git' },
 })
 vim.lsp.enable('rust-analyzer')
-- 
-- -- CSS Language Server
-- vim.lsp.config('cssls', {
--   capabilities = capabilities,
--   cmd = { 'vscode-css-language-server', '--stdio' },
--   filetypes = { 'css', 'scss', 'less' },
--   root_markers = { 'package.json', '.git' },
-- })
-- vim.lsp.enable('cssls')
-- 
-- -- CSS Variables Language Server
-- vim.lsp.config('css_variables', {
--   capabilities = capabilities,
--   cmd = { 'css-variables-language-server', '--stdio' },
--   filetypes = { 'css', 'scss', 'less' },
--   root_markers = { 'package.json', '.git' },
-- })
-- vim.lsp.enable('css_variables')
-- 
-- -- Docker Compose Language Service
-- vim.lsp.config('docker_compose_language_service', {
--   capabilities = capabilities,
--   cmd = { 'docker-compose-langserver', '--stdio' },
--   filetypes = { 'yaml.docker-compose', 'yaml' },
--   root_markers = { 'docker-compose.yaml', 'docker-compose.yml', 'compose.yaml', 'compose.yml', '.git' },
-- })
-- vim.lsp.enable('docker_compose_language_service')
-- 
-- -- Docker Language Server
-- vim.lsp.config('dockerls', {
--   capabilities = capabilities,
--   cmd = { 'docker-langserver', '--stdio' },
--   filetypes = { 'dockerfile' },
--   root_markers = { '.git' },
-- })
-- vim.lsp.enable('dockerls')
-- 
-- -- Dockerfile Language Server
-- vim.lsp.config('docker_language_server', {
--   capabilities = capabilities,
--   cmd = { 'docker-language-server-nodejs', '--stdio' },
--   filetypes = { 'dockerfile' },
--   root_markers = { '.git' },
-- })
-- vim.lsp.enable('docker_language_server')
-- 
-- -- Fish Language Server
-- vim.lsp.config('fish_lsp', {
--   capabilities = capabilities,
--   cmd = { 'fish-lsp', 'start' },
--   filetypes = { 'fish' },
--   root_markers = { '.git' },
-- })
-- vim.lsp.enable('fish_lsp')
-- 
-- -- GLSL Analyzer
-- vim.lsp.config('glsl_analyzer', {
--   capabilities = capabilities,
--   cmd = { 'glsl_analyzer' },
--   filetypes = { 'glsl', 'vert', 'frag', 'geom', 'tesc', 'tese', 'comp' },
--   root_markers = { '.git' },
-- })
-- vim.lsp.enable('glsl_analyzer')
-- 
-- -- HTML Language Server
-- vim.lsp.config('html', {
--   capabilities = capabilities,
--   cmd = { 'vscode-html-language-server', '--stdio' },
--   filetypes = { 'html', 'htmldjango' },
--   root_markers = { 'package.json', '.git' },
-- })
-- vim.lsp.enable('html')
-- 
-- -- PostgreSQL Language Server
-- vim.lsp.config('postgres_lsp', {
--   capabilities = capabilities,
--   cmd = { 'postgres-lsp' },
--   filetypes = { 'sql', 'pgsql' },
--   root_markers = { '.git' },
-- })
-- vim.lsp.enable('postgres_lsp')
-- 
-- -- Python LSP Server (alternative to Pyright, keeping commented as you have pyright enabled)
-- -- vim.lsp.config('pylsp', {
-- --   capabilities = capabilities,
-- --   cmd = { 'pylsp' },
-- --   filetypes = { 'python' },
-- --   root_dir = get_python_root,
-- --   settings = {
-- --     pylsp = {
-- --       plugins = {
-- --         pycodestyle = { enabled = false },
-- --         mccabe = { enabled = false },
-- --         pyflakes = { enabled = false },
-- --       }
-- --     }
-- --   }
-- -- })
-- -- vim.lsp.enable('pylsp')
-- 
-- -- Terraform Language Server
-- vim.lsp.config('terraformls', {
--   capabilities = capabilities,
--   cmd = { 'terraform-ls', 'serve' },
--   filetypes = { 'terraform', 'tf', 'terraform-vars' },
--   root_markers = { '.terraform', '.git' },
-- })
-- vim.lsp.enable('terraformls')
-- 
-- -- TypeScript Language Server
-- vim.lsp.config('ts_ls', {
--   capabilities = capabilities,
--   cmd = { 'typescript-language-server', '--stdio' },
--   filetypes = { 'javascript', 'javascriptreact', 'javascript.jsx', 'typescript', 'typescriptreact', 'typescript.tsx' },
--   root_markers = { 'package.json', 'tsconfig.json', 'jsconfig.json', '.git' },
-- })
-- vim.lsp.enable('ts_ls')
-- 
-- cmp.setup.filetype('gitcommit', {
--     sources = cmp.config.sources({
--       { name = 'git' },
--     }, {
--       { name = 'buffer' },
--     })
--  })

vim.api.nvim_set_hl(0, "CmpItemKindCopilot", {fg ="#8CB684"})



-- local bufnr = vim.api.nvim_get_current_buf()
-- local params = { textDocument = vim.lsp.util.make_text_document_params(bufnr) }
-- 
-- vim.lsp.buf_request(0, "textDocument/semanticTokens/full", params,
--   function(err, result, ctx, config)
--     if err then
--         print("Error fetching semantic tokens: " .. vim.inspect(err))
--         return
--     end
--     if not result or not result.data then
--         print("No semantic tokens returned")
--         return
--     end
--     -- Print the raw data for semantic tokens
--     print(vim.inspect(result.data))
--   end
-- )
 





--  local lsp = require 'lspconfig'
--  require'lspconfig'.clangd.setup {
--          cmd = { "clangd", "--background-index", "--query-driver=/Users/tol/.espressif/tools/xtensa-esp32-elf/esp-2020r3-8.4.0/**/bin/xtensa-esp32-elf-*" },
--          root_dir = lsp.util.root_pattern('build/compile_commands.json', '.git'),
--          }
--
-- local use = require('packer').use
-- require('packer').startup(function()
--   use 'neovim/nvim-lspconfig' -- Collection of configurations for built-in LSP client
--   use 'hrsh7th/nvim-cmp' -- Autocompletion plugin
--   use 'hrsh7th/cmp-nvim-lsp' -- LSP source for nvim-cmp
--   use 'saadparwaiz1/cmp_luasnip' -- Snippets source for nvim-cmp
--   use 'L3MON4D3/LuaSnip' -- Snippets plugin
-- end)
--
-- -- Add additional capabilities supported by nvim-cmp
-- local capabilities = vim.lsp.protocol.make_client_capabilities()
-- capabilities = require('cmp_nvim_lsp').update_capabilities(capabilities)
--
--
-- local lspconfig = require('lspconfig')
--
-- -- Enable some language servers with the additional completion capabilities offered by nvim-cmp
-- local servers = { 'clangd' }
-- for _, lsp in ipairs(servers) do
--   lspconfig[lsp].setup {
--     -- on_attach = my_custom_on_attach,
--     capabilities = capabilities,
--   }
-- end
--
-- -- Set completeopt to have a better completion experience
-- vim.o.completeopt = 'menuone,noselect'
--
-- -- luasnip setup
-- local luasnip = require 'luasnip'
--
-- -- nvim-cmp setup
-- local cmp = require 'cmp'
-- cmp.setup {
--   snippet = {
--     expand = function(args)
--       require('luasnip').lsp_expand(args.body)
--     end,
--   },
--   mapping = {
--     ['<C-p>'] = cmp.mapping.select_prev_item(),
--     ['<C-n>'] = cmp.mapping.select_next_item(),
--     ['<C-d>'] = cmp.mapping.scroll_docs(-4),
--     ['<C-f>'] = cmp.mapping.scroll_docs(4),
--     ['<C-Space>'] = cmp.mapping.complete(),
--     ['<C-e>'] = cmp.mapping.close(),
--     ['<CR>'] = cmp.mapping.confirm {
--       behavior = cmp.ConfirmBehavior.Replace,
--       select = true,
--     },
--     ['<Tab>'] = function(fallback)
--       if cmp.visible() then
--         cmp.select_next_item()
--       elseif luasnip.expand_or_jumpable() then
--         luasnip.expand_or_jump()
--       else
--         fallback()
--       end
--     end,
--     ['<S-Tab>'] = function(fallback)
--       if cmp.visible() then
--         cmp.select_prev_item()
--       elseif luasnip.jumpable(-1) then
--         luasnip.jump(-1)
--       else
--         fallback()
--       end
--     end,
--   },
--   sources = {
--     { name = 'nvim_lsp' },
--     { name = 'luasnip' },
--   },
-- }



-- LSP / CLOJURE ETC


vim.api.nvim_create_autocmd({ 'VimEnter', 'VimResized' }, {
  desc = 'Setup LSP hover window',
  callback = function()
    vim.g.hover_window_width = math.floor(vim.o.columns * 0.9)
    vim.g.hover_window_height = math.floor(vim.o.lines * 0.4)

    --vim.lsp.handlers['hover'] = vim.lsp.with(vim.lsp.handlers.hover, {
    --  border = 'rounded',
    --  max_width = width,
    --  max_height = height,
    --})
  end,
})

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client:supports_method('textDocument/completion') then
          -- Optional: trigger autocompletion on EVERY keypress. May be slow!
          -- local chars = {}; for i = 32, 126 do table.insert(chars, string.char(i)) end
          -- client.server_capabilities.completionProvider.triggerCharacters = chars

          vim.lsp.completion.enable(true, client.id, args.buf, {autotrigger = true})
    end
    if client.supports_method('textDocument/rename') then
        vim.keymap.set('n', 'gR', function()
            vim.lsp.buf.rename()
        end)
      -- Create a keymap for vim.lsp.buf.rename()
    end
    if client.supports_method('textDocument/implementation') then
      -- Create a keymap for vim.lsp.buf.implementation
        vim.keymap.set('n', 'gi', function()
            vim.lsp.buf.implementation()
        end)
    end
    vim.keymap.set('n', 'gd', function()
        vim.lsp.buf.definition()
    end)
    -- vim.keymap.set('n', 'gd', function()
    --     local params = vim.lsp.util.make_position_params()
    --     local res = vim.lsp.buf_request_sync(0, 'textDocument/definition', params, 500)
    --     if not res or vim.tbl_isempty(res) then
    --         vim.cmd('normal! gd')
    --     else
    --         -- jump to first location
    --         local def = res[1][1]
    --         vim.lsp.util.jump_to_location(def, 'utf-8')
    --     end
    -- end, { noremap = true, silent = true })
    vim.keymap.set('n', 'gh', function()
        vim.lsp.buf.hover({
            border = 'rounded',
            max_width = vim.g.hover_window_width,
            max_height = vim.g.hover_window_height,
        })
    end)
    vim.keymap.set('n', 'gr', function()
        vim.lsp.buf.references()
    end)
    vim.keymap.set('n', 'gu', function()
        vim.lsp.buf.incoming_calls()
    end)
    vim.keymap.set('n', 'gq', function()
        vim.lsp.buf.format()
    end)
    vim.keymap.set('v', 'gq', function()
        vim.lsp.buf.format()
    end)
    vim.keymap.set('n', '<M-CR>', vim.lsp.buf.code_action)
  end,
})

