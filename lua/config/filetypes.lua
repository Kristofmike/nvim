local function set_go_tab_opts(bufnr)
  vim.bo[bufnr].tabstop = 4
  vim.bo[bufnr].shiftwidth = 4
  vim.bo[bufnr].softtabstop = 4
  vim.bo[bufnr].expandtab = false
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = "go",
  callback = function(args)
    set_go_tab_opts(args.buf)
  end,
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    if vim.bo[args.buf].filetype == "go" then
      set_go_tab_opts(args.buf)
    end
  end,
})

