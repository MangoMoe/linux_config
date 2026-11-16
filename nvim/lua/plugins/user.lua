-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- You can also add or configure plugins by creating files in this `plugins/` folder
-- PLEASE REMOVE THE EXAMPLES YOU HAVE NO INTEREST IN BEFORE ENABLING THIS FILE
-- Here are some examples:

---@type LazySpec
return {
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      -- your configuration comes here
      -- or leave it empty to use the default settings
      -- refer to the configuration section below
      highlight = {
        pattern = [[.*<(KEYWORDS)\s]],
      },
    },
  },
  {
    "nvim-mini/mini.surround",
    version = "*",
    config = function()
      require("mini.surround").setup {
        search_method = "cover_or_nearest",
      }
    end,
  },
  {
    "MagicDuck/grug-far.nvim",
    -- Note (lazy loading): grug-far.lua defers all it's requires so it's lazy by default
    -- additional lazy config to defer loading is not really needed...
    config = function()
      -- optional setup call to override plugin options
      -- alternatively you can set options with vim.g.grug_far = { ... }
      require("grug-far").setup {
        -- options, see Configuration section below
        -- there are no required options atm
      }
    end,
  },
  { "monaqa/dial.nvim", lazy = true },
  { "chrisgrieser/nvim-spider", lazy = true },
  {
    "smoka7/hop.nvim",
    version = "*",
    opts = {
      -- keys = "etovxqpdygfblzhckisuran",
    },
  },
  {
    "maxmx03/fluoromachine.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      local fm = require "fluoromachine"

      fm.setup {
        -- glow = true,
        theme = "fluoromachine",
        -- transparent = true,
        colors = function(_, color)
          -- local darken = color.darken
          -- local lighten = color.lighten
          -- local blend = color.blend
          -- local shade = color.shade
          -- local tint = color.tint
          return {
            -- bg = "#190920",
            -- bgdark = darken("#190920", 20),
            -- cyan = "#49eaff",
            -- red = "#ff1e34",
            -- yellow = "#ffe756",
            -- orange = "#f38e21",
            -- pink = "#ffadff",
            -- purple = "#9544f7",
            editor = {
              currentline = "#4F0880",
            },
          }
        end,
      }

      vim.cmd.colorscheme "fluoromachine"
    end,
  },
  -- {
  --   "nvim-mini/mini.jump2d",
  --   version = "*",
  --   config = function() require("mini.jump2d").setup { mappings = { start_jumping = "<leader>s" } } end,
  -- },
  {
    "RitschAlex/jupyter_ascending.nvim",
    config = function() require("jupyter_ascending").setup() end,
  },
  {
    "HiPhish/rainbow-delimiters.nvim",
    config = function()
      require("rainbow-delimiters.setup").setup {
        highlight = {
          "RainbowDelimiterBlue",
          "RainbowDelimiterOrange",
          "RainbowDelimiterGreen",
          "RainbowDelimiterViolet",
          "RainbowDelimiterCyan",
          "RainbowDelimiterRed",
          "RainbowDelimiterYellow",
        },
      }
    end,
  },

  {
    "chentoast/marks.nvim",
    event = "VeryLazy",
    opts = {},
  },

  -- == Examples of Adding Plugins ==

  -- "andweeb/presence.nvim",
  -- {
  --   "ray-x/lsp_signature.nvim",
  --   event = "BufRead",
  --   config = function() require("lsp_signature").setup() end,
  -- },
  --
  -- == Examples of Overriding Plugins ==

  {
    "akinsho/bufferline.nvim",
    -- -- does this undo other config?
    -- config = function()
    --   require("bufferline").setup {
    --     options = {
    --       show_buffer_close_icons = false,
    --       show_close_icon = false,
    --       style_preset = {
    --         require("bufferline").style_preset.no_italic,
    --         require("bufferline").style_preset.no_bold,
    --       },
    --     },
    --   }
    -- end,
    options = {
      show_buffer_close_icons = false,
      show_close_icon = false,
      style_preset = {
        require("bufferline").style_preset.no_italic,
        require("bufferline").style_preset.no_bold,
      },
    },
  },
  {
    "okuuva/auto-save.nvim",
    opts = {
      debounce_delay = 5000,
    },
  },

  -- {
  --   "numToStr/Comment.nvim",
  --   config = function()
  --     require("Comment.nvim").setup {
  --       options = {
  --         ignore = "^$",
  --       },
  --     }
  --   end,
  -- },

  -- -- customize dashboard options
  -- {
  --   "folke/snacks.nvim",
  --   opts = {
  --     dashboard = {
  --       preset = {
  --         header = table.concat({
  --           " █████  ███████ ████████ ██████   ██████ ",
  --           "██   ██ ██         ██    ██   ██ ██    ██",
  --           "███████ ███████    ██    ██████  ██    ██",
  --           "██   ██      ██    ██    ██   ██ ██    ██",
  --           "██   ██ ███████    ██    ██   ██  ██████ ",
  --           "",
  --           "███    ██ ██    ██ ██ ███    ███",
  --           "████   ██ ██    ██ ██ ████  ████",
  --           "██ ██  ██ ██    ██ ██ ██ ████ ██",
  --           "██  ██ ██  ██  ██  ██ ██  ██  ██",
  --           "██   ████   ████   ██ ██      ██",
  --         }, "\n"),
  --       },
  --     },
  --   },
  -- },
  --
  -- -- You can disable default plugins as follows:
  -- { "max397574/better-escape.nvim", enabled = false },
  --
  -- -- You can also easily customize additional setup of plugins that is outside of the plugin's setup call
  -- {
  --   "L3MON4D3/LuaSnip",
  --   config = function(plugin, opts)
  --     require "astronvim.plugins.configs.luasnip"(plugin, opts) -- include the default astronvim config that calls the setup call
  --     -- add more custom luasnip configuration such as filetype extend or custom snippets
  --     local luasnip = require "luasnip"
  --     luasnip.filetype_extend("javascript", { "javascriptreact" })
  --   end,
  -- },
  --
  -- {
  --   "windwp/nvim-autopairs",
  --   config = function(plugin, opts)
  --     require "astronvim.plugins.configs.nvim-autopairs"(plugin, opts) -- include the default astronvim config that calls the setup call
  --     -- add more custom autopairs configuration such as custom rules
  --     local npairs = require "nvim-autopairs"
  --     local Rule = require "nvim-autopairs.rule"
  --     local cond = require "nvim-autopairs.conds"
  --     npairs.add_rules(
  --       {
  --         Rule("$", "$", { "tex", "latex" })
  --           -- don't add a pair if the next character is %
  --           :with_pair(cond.not_after_regex "%%")
  --           -- don't add a pair if  the previous character is xxx
  --           :with_pair(
  --             cond.not_before_regex("xxx", 3)
  --           )
  --           -- don't move right when repeat character
  --           :with_move(cond.none())
  --           -- don't delete if the next character is xx
  --           :with_del(cond.not_after_regex "xx")
  --           -- disable adding a newline when you press <cr>
  --           :with_cr(cond.none()),
  --       },
  --       -- disable for .vim files, but it work for another filetypes
  --       Rule("a", "a", "-vim")
  --     )
  --   end,
  -- },
}
