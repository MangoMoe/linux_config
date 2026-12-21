return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      autocmds = {
        -- first key is the augroup name
        terminal_settings = {
          -- the value is a list of autocommands to create
          {
            -- event is added here as a string or a list-like table of events
            -- event = "VimEnter",
            event = "FileType",
            -- the rest of the autocmd options (:h nvim_create_autocmd)
            desc = "Insert mode text replacements",
            callback = function()
              vim.keymap.set("ia", "cell", '# %% jupyter={"source_hidden": true}', { buffer = true })
              vim.keymap.set("ia", "mark", "# %% [markdown]", { buffer = true })
            end,
          },
        },
      },
      mappings = {
        -- first key is the mode
        n = {
          ["`"] = { "'" },
          ["'"] = { "`" },
          -- Probably have to disable whatever comment plugin astronvim uses
          -- ["<C-_>"] = { function() require("Comment.api").toggle.linewise.current() end },
          -- second key is the lefthand side of the map
          -- ["<space>"] = { "@q", desc = "Run `q` macro" },
          -- mappings seen under group name "Buffer"
          ["<Leader>bn"] = { "<cmd>tabnew<cr>", desc = "New tab" },
          -- ["<Leader>bD"] = {
          --   function()
          --     require("astroui.status").heirline.buffer_picker(function(bufnr)
          --       require("astrocore.buffer").close(bufnr)
          --     end)
          --   end,
          --   desc = "Pick to close",
          -- },
          -- tables with just a `desc` key will be registered with which-key if it's installed
          -- this is useful for naming menus
          ["<Leader>b"] = { desc = "Buffers" },
          -- quick save
          -- ["<C-s>"] = { ":w!<cr>", desc = "Save File" },  -- change description but the same command
          -- ["<Leader>bg"] = { "<cmd>BufferLinePick<cr>" },
          -- nnoremap <silent> gb :BufferLinePick<CR>
          ["<Leader>s"] = { "<cmd>HopChar1<cr>", desc = "Jump to typed character with hints" },
          ["<Leader>j"] = { desc = "Jupyter Ascending" },
          ["<Leader>js"] = { "<cmd>JupyterStartServer<cr>", desc = "Start Jupyter Server for Synced File" },
          ["<Leader>jk"] = { "<cmd>JupyterStopServer<cr>", desc = "Kill/Stop Jupyter Server for Synced File" },
          ["<Leader>e"] = { "<cmd>Neotree current toggle<cr>", desc = "Open Neotree in the current window" },
          ["<Leader>be"] = {
            "<cmd>Neotree buffers current toggle<cr>",
            desc = "Open Buffer list in Neotree in the current window",
          },
        },
        t = {
          -- setting a mapping to false will disable it
          -- ["<example>"] = false,
        },
      },
    },
  },
  {
    "AstroNvim/astrolsp",
    ---@type AstroLSPOpts
    opts = {
      mappings = {
        n = {
          -- this mapping will only be set in buffers with an LSP attached
          gh = {
            function() vim.lsp.buf.hover() end,
            desc = "Hover symbol details",
          },
          -- condition for only server with declaration capabilities
          ["[c-]"] = {
            function() vim.lsp.buf.declaration() end,
            desc = "Declaration of current symbol",
            cond = "textDocument/declaration",
          },
        },
        i = {
          ["<C-h>"] = {
            function() vim.lsp.buf.hover() end,
          },
          -- Doesn't work for some reason
          -- ["<C-A-s>"] = {
          --   function() vim.lsp.buf.signature_help { focus = true } end,
          -- },
        },
      },
    },
  },
}
