return {
  	{
      'nvim-mini/mini.nvim', version = '*'
    },
    {
        "folke/trouble.nvim" 
    },
    {
        "folke/lazydev.nvim",
        ft = "lua", -- only load on lua files
        opts = {
            library = {
                -- See the configuration section for more details
                -- Load luvit types when the `vim.uv` word is found
                { path = "${3rd}/luv/library", words = { "vim%.uv" } },
                "lazy.nvim", "~/.config/nvim/lua"
            },
        },
    },
    -- {
    --     "folke/neoconf.nvim",
    --     opts = {
    --         servers = {
    --             lua_ls = {
    --                 settings = {
    --                     Lua = {
    --                         workspace = {
    --                             -- Make the server aware of the `lazydev.nvim` plugin
    --                             library = {
    --                                 "${3rd}/luv/library",
    --                             },
    --                         },
    --                     },
    --                 },
    --             },
    --         },
    --     },
    -- },
    {
        "ibhagwan/fzf-lua",
        -- optional for icon support
        dependencies = { "nvim-tree/nvim-web-devicons" },
        -- or if using mini.icons/mini.nvim
        -- dependencies = { "nvim-mini/mini.icons" },
        opts = {}
    },
    {
        "mason-org/mason.nvim",
        opts = {
            ui = {
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗",
                    

                }
            }
        },
    },
    {
        'windwp/nvim-autopairs',
        event = "InsertEnter",
        config = true,
        opts = { map_cr = false }
        -- use opts = {} for passing setup options
        -- this is equivalent to setup({}) function
    },
    {   'dgagn/diagflow.nvim',
         opts = {
            enable = true,
            max_width = 99,  -- The maximum width of the diagnostic messages
            max_height = 14, -- the maximum height per diagnostics
            severity_colors = {  -- The highlight groups to use for each diagnostic severity level
                error = "DiagnosticFloatingError",
                warning = "DiagnosticFloatingWarn",
                info = "DiagnosticFloatingInfo",
                hint = "DiagnosticFloatingHint",
            },
            format = function(diag)
                 return require('plugins.diagflow').Diagflow_format(diag)
                 -- print(vim.inspect(diag))
                 -- return " " .. diag.message .. " "
            end,
            gap_size = 1,
            scope = 'line', -- 'cursor', 'line' this changes the scope, so instead of showing errors under the cursor, it shows errors on the entire line.
            padding_top = 0,
            padding_right = 0,
            text_align = 'right', -- 'left', 'right'
            placement = 'top', -- 'top', 'inline'
            inline_padding_left = 4, -- the padding left when the placement is inline
            update_event = { 'DiagnosticChanged', 'BufReadPost' }, -- the event that updates the diagnostics cache
            -- toggle_event = { 'InsertEnter' }, -- if InsertEnter, can toggle the diagnostics on inserts
            toggle_event = { }, -- if InsertEnter, can toggle the diagnostics on inserts
            show_sign = false, -- set to true if you want to render the diagnostic sign before the diagnostic message. also seems to break if false?
            render_event = { 'DiagnosticChanged', 'CursorMoved' },
            show_borders = false,
        }
},

{  'TimUntersberger/neogit', },
{  'kylechui/nvim-surround',
    opts = {
        highlight = { -- Highlight before inserting/changing surrounds
            duration = 3,
        }
    }
 },
{ 'zbirenbaum/copilot.lua',
dependencies = {
    "copilotlsp-nvim/copilot-lsp",
    init = function()
        vim.g.copilot_nes_debounce = 500
    end,
},
opts = {
  panel = {
    enabled = false,
    auto_refresh = true,
    keymap = {
      jump_prev = "<LocalLeader>j",
      jump_next = "<LocalLeader>k",
      -- accept = "<CR>",
      refresh = "<Leader>gr",
      open = "<LocalLeader><CR>"
    },
    layout = {
      position = "bottom", -- | top | left | right
      ratio = 0.25
    },
  },
  nes = {
    enabled = true,
    keymap = {
        accept_and_goto = "<leader>p",
        accept = false,
        dismiss = "<Esc><Esc>",
    },
    },
  suggestion = {
    enabled = true,
    auto_trigger = true,
    hide_during_completion = true,
    debounce = 25,
    keymap = {
      -- accept = "<CR>",
      accept_word = "<M-CR>",
      accept_line = "<M-`>",
      next = "<LocalLeader>l",
      prev = "<LocalLeader>h",
      dismiss = "<Esc>",
    },
  },
  filetypes = {
    markdown = false,
    help = false,
    gitcommit = false,
    gitrebase = false,
    hgcommit = false,
    svn = false,
    cvs = false,
    ["."] = false,
  },
  copilot_node_command = 'node', -- Node.js version must be > 18.x
  server_opts_overrides = {},
}
},
{ 
     'CopilotC-Nvim/CopilotChat.nvim',
     dependencies = { 'nvim-lua/plenary.nvim' },
     opts = {
{
  -- Shared config starts here (can be passed to functions at runtime and configured via setup function)

  system_prompt = 'COPILOT_INSTRUCTIONS', -- System prompt to use (can be specified manually in prompt via /).

  agent = 'copilot', -- Default agent to use, see ':CopilotChatAgents' for available agents (can be specified manually in prompt via @).
  context = nil, -- Default context or array of contexts to use (can be specified manually in prompt via #).
  sticky = nil, -- Default sticky prompt or array of sticky prompts to use at start of every new chat.

  temperature = 0.1, -- GPT result temperature
  headless = false, -- Do not write to chat buffer and use history (useful for using custom processing)
  stream = nil, -- Function called when receiving stream updates (returned string is appended to the chat buffer)
  callback = nil, -- Function called when full response is received (retuned string is stored to history)
  remember_as_sticky = true, -- Remember model/agent/context as sticky prompts when asking questions

  -- default selection
  -- see select.lua for implementation
  --selection = select.visual,

  -- default window options
  window = {
    layout = 'vertical', -- 'vertical', 'horizontal', 'float', 'replace', or a function that returns the layout
    width = 0.5, -- fractional width of parent, or absolute width in columns when > 1
    height = 0.5, -- fractional height of parent, or absolute height in rows when > 1
    -- Options below only apply to floating windows
    relative = 'editor', -- 'editor', 'win', 'cursor', 'mouse'
    border = 'single', -- 'none', single', 'double', 'rounded', 'solid', 'shadow'
    row = nil, -- row position of the window, default is centered
    col = nil, -- column position of the window, default is centered
    title = 'Copilot Chat', -- title of chat window
    footer = nil, -- footer of chat window
    zindex = 1, -- determines if window is on top or below other floating windows
  },

  show_help = true, -- Shows help message as virtual lines when waiting for user input
  highlight_selection = true, -- Highlight selection
  highlight_headers = true, -- Highlight headers in chat, disable if using markdown renderers (like render-markdown.nvim)
  references_display = 'virtual', -- 'virtual', 'write', Display references in chat as virtual text or write to buffer
  auto_follow_cursor = true, -- Auto-follow cursor in chat
  auto_insert_mode = false, -- Automatically enter insert mode when opening window and on new prompt
  insert_at_end = false, -- Move cursor to end of buffer when inserting text
  clear_chat_on_new_prompt = false, -- Clears chat on every new prompt

  -- Static config starts here (can be configured only via setup function)

  debug = false, -- Enable debug logging (same as 'log_level = 'debug')
  log_level = 'info', -- Log level to use, 'trace', 'debug', 'info', 'warn', 'error', 'fatal'
  proxy = nil, -- [protocol://]host[:port] Use this proxy
  allow_insecure = false, -- Allow insecure server connections

  chat_autocomplete = true, -- Enable chat autocompletion (when disabled, requires manual `mappings.complete` trigger)

  log_path = vim.fn.stdpath('state') .. '/CopilotChat.log', -- Default path to log file
  history_path = vim.fn.stdpath('data') .. '/copilotchat_history', -- Default path to stored history

  question_header = '# User ', -- Header to use for user questions
  answer_header = '# Copilot ', -- Header to use for AI answers
  error_header = '# Error ', -- Header to use for errors
  separator = '───', -- Separator to use in chat

  -- default providers
  -- see config/providers.lua for implementation
  providers = {
    copilot = { },
    github_models = { },
    copilot_embeddings = { },
  },

  -- default contexts
  -- see config/contexts.lua for implementation
  contexts = {
    buffer = { },
    buffers = { },
    file = { },
    files = { },
    git = { },
    url = { },
    register = { },
    quickfix = { },
    system = { }
  },

  -- default prompts
  -- see config/prompts.lua for implementation
  prompts = {
    Explain = {
      prompt = 'Write an explanation for the selected code as paragraphs of text.',
      system_prompt = 'COPILOT_EXPLAIN',
    },
    Review = {
      prompt = 'Review the selected code.',
      system_prompt = 'COPILOT_REVIEW',
    },
    Fix = {
      prompt = 'There is a problem in this code. Identify the issues and rewrite the code with fixes. Explain what was wrong and how your changes address the problems.',
    },
    Optimize = {
      prompt = 'Optimize the selected code to improve performance and readability. Explain your optimization strategy and the benefits of your changes.',
    },
    Docs = {
      prompt = 'Please add documentation comments to the selected code.',
    },
    Tests = {
      prompt = 'Please generate tests for my code.',
    },
    Commit = {
      prompt = 'Write commit message for the change with commitizen convention. Keep the title under 50 characters and wrap message at 72 characters. Format as a gitcommit code block.',
      context = 'git:staged',
    },
  },

  -- default mappings
  -- see config/mappings.lua for implementation
  mappings = {
    complete = {
      insert = '<Tab>',
    },
    close = {
      normal = 'q',
      insert = '<C-c>',
    },
    reset = {
      normal = '<C-l>',
      insert = '<C-l>',
    },
    submit_prompt = {
      normal = '<CR>',
      insert = '<C-s>',
    },
    toggle_sticky = {
      normal = 'grr',
    },
    clear_stickies = {
      normal = 'grx',
    },
    accept_diff = {
      normal = '<C-y>',
      insert = '<C-y>',
    },
    jump_to_diff = {
      normal = 'gj',
    },
    quickfix_answers = {
      normal = 'gqa',
    },
    quickfix_diffs = {
      normal = 'gqd',
    },
    yank_diff = {
      normal = 'gy',
      register = '"', -- Default register to use for yanking
    },
    show_diff = {
      normal = 'gd',
      full_diff = false, -- Show full diff instead of unified diff when showing diff window
    },
    show_info = {
      normal = 'gi',
    },
    show_context = {
      normal = 'gc',
    },
    show_help = {
      normal = 'gh',
    },
  },
}
}
}, 
{
     'sindrets/diffview.nvim',
     opts = {
  diff_binaries = false,    -- Show diffs for binaries
  enhanced_diff_hl = false, -- See ':h diffview-config-enhanced_diff_hl'
  git_cmd = { "git" },      -- The git executable followed by default args.
  hg_cmd = { "hg" },        -- The hg executable followed by default args.
  use_icons = true,         -- Requires nvim-web-devicons
  show_help_hints = true,   -- Show hints for how to open the help panel
  watch_index = true,       -- Update views and index buffers when the git index changes.
  icons = {                 -- Only applies when use_icons is true.
    folder_closed = "",
    folder_open = "",
  },
  signs = {
    fold_closed = "",
    fold_open = "",
    done = "✓",
  },
  view = {
    -- Configure the layout and behavior of different types of views.
    -- Available layouts:
    --  'diff1_plain'
    --    |'diff2_horizontal'
    --    |'diff2_vertical'
    --    |'diff3_horizontal'
    --    |'diff3_vertical'
    --    |'diff3_mixed'
    --    |'diff4_mixed'
    -- For more info, see ':h diffview-config-view.x.layout'.
    default = {
      -- Config for changed files, and staged files in diff views.
      layout = "diff2_horizontal",
      winbar_info = true,          -- See ':h diffview-config-view.x.winbar_info'
    },
    merge_tool = {
      -- Config for conflicted files in diff views during a merge or rebase.
      layout = "diff3_horizontal",
      disable_diagnostics = true,   -- Temporarily disable diagnostics for conflict buffers while in the view.
      winbar_info = true,           -- See ':h diffview-config-view.x.winbar_info'
    },
    file_history = {
      -- Config for changed files in file history views.
      layout = "diff2_horizontal",
      winbar_info = false,          -- See ':h diffview-config-view.x.winbar_info'
    },
  },
  file_panel = {
    listing_style = "tree",             -- One of 'list' or 'tree'
    tree_options = {                    -- Only applies when listing_style is 'tree'
      flatten_dirs = true,              -- Flatten dirs that only contain one single dir
      folder_statuses = "only_folded",  -- One of 'never', 'only_folded' or 'always'.
    },
    win_config = {                      -- See ':h diffview-config-win_config'
      position = "left",
      width = 32,
      win_opts = {}
    },
  },
  file_history_panel = {
    log_options = {   -- See ':h diffview-config-log_options'
      git = {
        single_file = {
          diff_merges = "combined",
        },
        multi_file = {
          diff_merges = "first-parent",
        },
      },
      hg = {
        single_file = {},
        multi_file = {},
      },
    },
    win_config = {    -- See ':h diffview-config-win_config'
      position = "bottom",
      height = 16,
      win_opts = {}
    },
  },
  commit_log_panel = {
    win_config = {   -- See ':h diffview-config-win_config'
      win_opts = {},
    }
  },
  default_args = {    -- Default args prepended to the arg-list for the listed commands
    DiffviewOpen = {},
    DiffviewFileHistory = {},
  },
  hooks = {},         -- See ':h diffview-config-hooks'
    }
},  
{ 'nvim-telescope/telescope.nvim', }, 
{ 'nvim-telescope/telescope-fzf-native.nvim' }, 
    {'hrsh7th/cmp-nvim-lsp'},
    {'hrsh7th/cmp-buffer'},
    {'hrsh7th/cmp-path'},
    {'hrsh7th/cmp-cmdline'},
    {'hrsh7th/cmp-nvim-lsp-signature-help'},
    {'zbirenbaum/copilot-cmp', dependencies = { 'zbirenbaum/copilot.lua' } },
    {'hrsh7th/nvim-cmp'},
    {'petertriho/cmp-git'},
    {'onsails/lspkind.nvim',
    opts = {
        -- DEPRECATED (use mode instead): enables text annotations
        --
        -- default: true
        -- with_text = true,

        -- defines how annotations are shown
        -- default: symbol
        -- options: 'text', 'text_symbol', 'symbol_text', 'symbol'
        mode = 'symbol_text',

        -- default symbol map
        -- can be either 'default' (requires nerd-fonts font) or
        -- 'codicons' for codicon preset (requires vscode-codicons font)
        --
        -- default: 'default'
        preset = 'codicons',

        -- override preset symbols
        --
        -- default: {}
        symbol_map = {
            Text = "󰉿",
            Method = "󰆧",
            Function = "󰊕",
            Constructor = "",
            Field = "󰜢",
            Variable = "󰀫",
            Class = "󰠱",
            Interface = "",
            Module = "",
            Property = "󰜢",
            Unit = "󰑭",
            Value = "󰎠",
            Enum = "",
            Keyword = "󰌋",
            Snippet = "",
            Color = "󰏘",
            File = "󰈙",
            Reference = "󰈇",
            Folder = "󰉋",
            EnumMember = "",
            Constant = "󰏿",
            Struct = "󰙅",
            Event = "",
            Operator = "󰆕",
            TypeParameter = "",
            Copilot = "",
        },
    }},
    {'PaterJason/cmp-conjure',
        dependencies = { 'Olical/conjure' },
    },
    {'ray-x/lsp_signature.nvim',
    opts = {
        hint_enable = true,
        handler_opts = { border = "rounded" },
        floating_window_off_y = -2,
        hint_prefix = {
            above = "↙ ",  -- when the hint is on the line above the current line
            current = "← ",  -- when the hint is on the same line
            below = "↖ "  -- when the hint is on the line below the current line
        },
        transparency = 12, -- disabled by default, allow floating win transparent value 1~100
        shadow_blend = 66, -- if you using shadow as border use this set the opacity
        shadow_guibg = '#222325', -- if you using shadow as border use this set the color e.g. 'Green' or '#121315'
        }},
    {
        'andersevenrud/cmp-tmux'
    },

    -- { -- optional cmp completion source for require statements and module annotations
    -- "hrsh7th/nvim-cmp",
    -- opts = function(_, opts)
    --     opts.sources = opts.sources or {}
    --     table.insert(opts.sources, {
    --         name = "lazydev",
    --         group_index = 0, -- set group index to 0 to skip loading LuaLS completions
    --     })
    -- end,
    -- },
    { "Olical/nfnl", ft = "fennel" },
    {'https://git.sr.ht/~m15a/vim-fennel-syntax'},
    {
      dir = "/Users/tol/CODE/VIM/LISTA/metabuffer/metabuffer",
      name = "metabuffer",
      dev = true,
      opts = {
        ui = {
          animation = {
            time_scale = 0.1,
            backend = "mini"
        }},
      },
      cmd = { "Meta", "MetaResume", "MetaReload", "MetaCursorWord", "MetaResumeCursorWord", "MetaSync", "MetaPush" },
    },
}
