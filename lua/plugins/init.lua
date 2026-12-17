-- since this is just an example spec, don't actually load anything here and return an empty spec
-- stylua: ignore

-- every spec file under the "plugins" directory will be loaded automatically by lazy.nvim
--
-- In your plugin files, you can:
-- * add extra plugins
-- * disable/enabled LazyVim plugins
-- * override the configuration of LazyVim plugins
return {
  {
    'AlexvZyl/nordic.nvim',
    lazy = false,
    priority = 1000,
    opts = {
      -- transparent = {
      --     bg = false,
      --     float = true,
      -- },
    }
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "nordic",
    },
  },

  {
    "folke/snacks.nvim",
    opts = {
      lazygit = {
        win = { width = 0.97, height = 0.97 },
      },
      picker = {
        sources = {
          projects = {
            max_depth = 3,
            -- fd 9.0 skips .git folders, so list the repos explicitly, on every open to catch new worktrees
            config = function(opts)
              opts.projects = vim.tbl_map(
                vim.fs.dirname,
                vim.fn.globpath(
                  "~/.dotfiles,~/.dotfiles/.config/nvim,~/.dotfiles/.local/bin/cb,~/projects/*,~/projects/.github,~/projects/*/*,~/projects/*/*/*,~/projects/*/*/*/*,~/projects/*/.github",
                  ".git",
                  true,
                  true
                )
              )
              return opts
            end,
            -- The default format shortens every repo to its last folder, so all worktrees read "main"
            format = function(item)
              local parent_dir, repo_name = vim.fn.fnamemodify(item.file, ":~"):match("^(.*/)(.+)$")
              return {
                { "󰉋 ", "SnacksPickerDirectory" },
                { parent_dir, "SnacksPickerDir" },
                { repo_name, "SnacksPickerDirectory" },
              }
            end,
            -- Closest first: rank repos by how many leading folders they share with the cwd
            transform = function(item, ctx)
              local current_dir = ctx.filter.cwd
              if item.file == current_dir then
                return
              end
              local current_parts = vim.split(current_dir, "/")
              local shared_count = 0
              for index, part in ipairs(vim.split(item.file, "/")) do
                if part ~= current_parts[index] then
                  break
                end
                shared_count = shared_count + 1
              end
              item.score_add = shared_count * 10 -- outweighs the frecency bonus (max 8)
            end,
          },
        },
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      -- YAML LSP
      opts.servers.yamlls = vim.tbl_deep_extend("force", opts.servers.yamlls or {}, {
        settings = {
          yaml = {
            schemaStore = { enable = true },
            schemas = require('schemastore').yaml.schemas {
              extra = {
                {
                  description = "AWS SAM template schema",
                  fileMatch = { "*.yaml", "*.yml" },
                  name = "aws-sam",
                  url = "https://raw.githubusercontent.com/aws/serverless-application-model/main/samtranslator/schema/schema.json",
                },
              },
            },
            customTags = {
              "!Ref scalar",
              "!Ref sequence",
              "!GetAtt scalar",
              "!GetAtt sequence",
              "!Sub scalar",
              "!Sub sequence",
              "!If scalar",
              "!If sequence",
              "!Equals scalar",
              "!Equals sequence",
              "!Not scalar",
              "!Not sequence",
              "!And scalar",
              "!And sequence",
              "!Or scalar",
              "!Or sequence",
              "!FindInMap",
              "!Join sequence",
              "!Split",
              "!Select",
              "!Base64",
              "!Cidr",
              "!ImportValue",
              "!Condition",
              "!Transform",
            },
          },
        },
      })

      opts.servers.cssls = opts.servers.cssls or {}
      opts.servers.emmet_ls = opts.servers.emmet_ls or {}
      opts.servers.pyright = opts.servers.pyright or {}
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "jinja", "jinja_inline" } },
  },

  { "jidn/vim-dbml" },

  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "black" },
        javascript = { "prettier" },
        xml = { "xmlformatter" },
        sql = { "sqlfluff" },
      },
      formatters = {
        pg_format = {
          prepend_args = { "--spaces", "2" },
        },
      },
    }
  },

  { 'christoomey/vim-tmux-navigator' },
  { "tpope/vim-abolish" },
  { 'tpope/vim-fugitive' },

  { "nvim-mini/mini.pairs", enabled = false },

  {
    "jaklimoff/github-actions.nvim",
    dependencies = {
      "nvim-telescope/telescope.nvim",
      "nvim-lua/plenary.nvim",
    },
    config = function()
      require("github-actions").setup({
        debug = false,
        telescope_limit = 30,
      })
  
      vim.keymap.set("n", "<leader>ga", "<cmd>GithubActionsStatus<cr>",
        { desc = "GitHub Actions" })
    end,
  },

  {
    'saghen/blink.cmp',
    opts = {
      keymap = {
        preset = 'default',
        -- ['<Tab>'] = false,
        -- ['<CR>'] = false,
      },
      snippets = {
        preset = "luasnip",
      },
    }
  },

  {
    "nvim-mini/mini.align",
    version = false,
    config = function()
      require("mini.align").setup()
    end,
  },

  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewFileHistory" },
    keys = {
      {
        "<leader>gv",
        function()
          local is_diffview_open = require("diffview.lib").get_current_view() ~= nil
          vim.cmd(is_diffview_open and "DiffviewClose" or "DiffviewOpen")
        end,
        desc = "Git Diffview (toggle)",
      },
    },
  },
}
