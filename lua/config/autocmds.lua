-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Jinja templates (*.j2): formatters and linters of the inner language break on Jinja syntax.
vim.api.nvim_create_autocmd("BufEnter", {
  group = vim.api.nvim_create_augroup("jinja_templates", { clear = true }),
  pattern = "*.j2",
  callback = function(args)
    vim.b[args.buf].autoformat = false
    vim.diagnostic.enable(false, { bufnr = args.buf })
  end,
})
