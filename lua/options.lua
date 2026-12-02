vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.number = true
vim.opt.virtualedit = "block"
vim.opt.inccommand = "split" -- preview for :%s
vim.opt.ignorecase = true
vim.opt.splitright = true
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldnestmax = 4
vim.opt.colorcolumn = "100"
vim.opt.cinoptions = "(s,Ws,u2,U1,:s,l1"
vim.opt.grepprg = "rg --vimgrep --sort=path"
vim.opt.grepformat = "%f:%l:%c:%m"
vim.o.shellslash = true -- Avoid "No such file" and "Can't open errorfile" when doing :grep on Windows
vim.o.shellxquote = ""-- Avoid "Can't open errorfile" when doing :grep on Windows
-- note, :grep to go to pattern, :grep! to find it without going to it.

vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    if vim.bo.filetype == "lua" then
      vim.opt.foldmethod = "expr"
    else
      -- workaround for expr folding not working in c++ in some environments
      vim.opt.foldmethod = "syntax"
    end
  end,
})

if string.find(os.getenv("SHELL") and os.getenv("SHELL") or "", "bash") then
  vim.opt.shellcmdflag = "-c" -- On windows this defaults to "/s /c" but that only works for cmd.exe.
end

vim.api.nvim_create_user_command("WQ", "wq", {})
vim.api.nvim_create_user_command("Wq", "wq", {})
vim.api.nvim_create_user_command("Wqa", "wqa", {})
vim.api.nvim_create_user_command("W", "w", {})
vim.api.nvim_create_user_command("Wa", "wa", {})
vim.api.nvim_create_user_command("Qa", "qa", {})
vim.api.nvim_create_user_command("Q", "q", {})

vim.keymap.set({ "n", "i" }, "<C-c>", "<cmd>cclose<CR>", {
  desc = "Close quickfix list",
})

vim.keymap.set("x", "p", "P")
vim.keymap.set("x", "P", "p")

vim.keymap.set("n", "<leader>o", function()
  local line = unpack(vim.api.nvim_win_get_cursor(0)) -- note: can get column with local line, col =
  vim.fn.call("append", {line, ""})
end)
vim.keymap.set("n", "<leader>O", function()
  local line = unpack(vim.api.nvim_win_get_cursor(0))
  vim.fn.call("append", {line - 1, {""}})
end)

vim.keymap.set("n", "<leader>g", function()
  vim.cmd("silent grep! " .. vim.fn.input("Grep > "))
  vim.cmd("copen")
end)

vim.keymap.set("n", "<leader>w", function()
  local view = vim.fn.winsaveview()
  local search = vim.fn.getreg("/")
  vim.cmd([[%s/\s\+$//e]])
  vim.fn.setreg("/", search)
  vim.fn.winrestview(view)
end, { desc = "Trim trailing whitespace" })

-- Don't autocomment the next line
vim.api.nvim_create_autocmd("BufEnter", { command = "set formatoptions-=cro" })
vim.api.nvim_create_autocmd("BufEnter", { command = "setlocal formatoptions-=cro" })

-- Press Esc to get rid of the last search pattern.
vim.keymap.set("n", "<Esc>", function()
  vim.fn.setreg("/", "") -- clear search register
  vim.cmd("echo ''") -- clear the command line / error message
end, { silent = true, noremap = true })

vim.keymap.set("i", "<CR>", function()
  if vim.fn.search("{\\%#}", "n") ~= 0 then
    return "<CR><CR><Up><C-f>"
  else
    return "<CR>"
  end
end, { expr = true })

-- Enter insert mode on entering a terminal window.
vim.api.nvim_create_autocmd({"TermOpen", "BufEnter"}, {
  callback = function()
    if vim.opt.buftype:get() == "terminal" then
      vim.cmd(":startinsert")
    end
  end
})
-- Open a terminal window.
vim.keymap.set("n", "<leader>t", function()
  vim.cmd.vnew()
  vim.cmd.term()
  vim.cmd.wincmd("J")
  vim.api.nvim_win_set_height(0, 7)
  vim.cmd(":startinsert")
end)

-- Set up diagnostics for LSP
vim.diagnostic.config({
  virtual_text = true,
  virtual_lines = false,
})
local diagnostic_float = nil
local toggle_diagnostics = function()
  if diagnostic_float and vim.api.nvim_win_is_valid(diagnostic_float) then
    vim.api.nvim_win_close(diagnostic_float, true)
    diagnostic_float = nil
  else
    _, diagnostic_float = vim.diagnostic.open_float()
  end
end
-- Replace default <C-w>d which shows diagnostics but requires another <C-w>d to focus, then q to close.
vim.keymap.set("n", "<leader>d", toggle_diagnostics)
vim.keymap.set("n", "<C-w>d", toggle_diagnostics)

vim.cmd.colorscheme("vimlucas")

