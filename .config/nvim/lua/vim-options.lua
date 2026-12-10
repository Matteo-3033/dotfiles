-- Options
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.shiftround = true

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.opt.termguicolors = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.inccommand = "split"

vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.undofile = true
vim.opt.updatetime = 300

vim.g.mapleader = " "
vim.opt.clipboard = "unnamedplus"

vim.g.python3_host_prog = "~/.local/share/nvim/python/bin/python"

local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
if not string.find(vim.env.PATH, mason_bin, 1, true) then
	vim.env.PATH = mason_bin .. ":" .. vim.env.PATH
end

-- Navigation
vim.keymap.set("n", "<c-k>", ":wincmd k<CR>", { silent = true, desc = "Move to upper split" })
vim.keymap.set("n", "<c-j>", ":wincmd j<CR>", { silent = true, desc = "Move to lower split" })
vim.keymap.set("n", "<c-h>", ":wincmd h<CR>", { silent = true, desc = "Move to left split" })
vim.keymap.set("n", "<c-l>", ":wincmd l<CR>", { silent = true, desc = "Move to right split" })
vim.keymap.set("t", "<C-w>", "<C-\\><C-n><C-w>", { desc = "Window commands from terminal" })

vim.keymap.set({ "n", "v" }, "<Up>", "<Nop>")
vim.keymap.set({ "n", "v" }, "<Left>", "<Nop>")
vim.keymap.set({ "n", "v" }, "<Right>", "<Nop>")
vim.keymap.set({ "n", "v" }, "<Down>", "<Nop>")

-- New line without entering insert mode
vim.keymap.set("n", "<leader>o", "o<Esc>", { desc = "New line below" })
vim.keymap.set("n", "<leader>O", "O<Esc>", { desc = "New line above" })

-- Delete whole words in insert mode (Ctrl+Backspace / Ctrl+Del)
local function delete_word_after()
	local pos = vim.api.nvim_win_get_cursor(0)
	local row, col = pos[1], pos[2]
	local line = vim.api.nvim_get_current_line()
	if col >= #line then
		if row < vim.api.nvim_buf_line_count(0) then
			return vim.keycode("<C-g>u<Del>")
		end
		return ""
	end
	local rest = line:sub(col + 1)
	local match = vim.fn.matchstr(rest, [[\v^\s*(\k+|(\k@!\S)+)|^\s+]])
	if match == "" then
		return ""
	end
	return vim.keycode("<C-g>u") .. string.rep(vim.keycode("<Del>"), vim.fn.strchars(match))
end

vim.keymap.set("i", "<C-BS>", "<C-g>u<C-w>", { desc = "Delete word before cursor" })
vim.keymap.set("i", "<C-h>", "<C-g>u<C-w>", { desc = "Delete word before cursor" })
vim.keymap.set("i", "<C-Del>", delete_word_after, {
	expr = true,
	replace_keycodes = false,
	desc = "Delete word after cursor",
})

-- Inline diagnostics
vim.diagnostic.config({
	virtual_text = {
		prefix = "●",
		spacing = 2,
	},
	signs = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
})
vim.keymap.set("n", "<leader>xd", function()
	vim.diagnostic.open_float(nil, { focus = false, scope = "cursor" })
end, { desc = "Show diagnostics under cursor" })
vim.keymap.set("n", "<leader>xp", function()
	vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Go to previous diagnostic" })
vim.keymap.set("n", "<leader>xn", function()
	vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Go to next diagnostic" })
