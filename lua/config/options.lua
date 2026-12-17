-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.root_spec = { { ".git", "lua" }, "lsp", "cwd" }

-- Templates like `config.yaml.j2` get the filetype of `config.yaml`.
vim.filetype.add({
  pattern = {
    [".*%.j2"] = function(path)
      return vim.filetype.match({ filename = path:gsub("%.j2$", "") }) or "jinja"
    end,
  },
})
