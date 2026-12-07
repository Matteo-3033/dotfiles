-- Style
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")
vim.cmd("set shiftwidth=3")
vim.cmd("set number relativenumber")
vim.cmd("set cursorline")
vim.cmd("set ignorecase")
vim.cmd("set smartcase")

vim.cmd("set ai")
vim.cmd("set si")
vim.cmd("set et")
vim.cmd("set sr")
vim.cmd("set sts=4")
vim.cmd("set sw=4")

vim.g.mapleader = " "

vim.api.nvim_set_option("clipboard", "unnamed")

vim.g.python3_host_prog = "~/.local/share/nvim/python/bin/python"

local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
if not string.find(vim.env.PATH, mason_bin, 1, true) then
	vim.env.PATH = mason_bin .. ":" .. vim.env.PATH
end

-- Navigation
vim.keymap.set("n", "<c-k>", ":wincmd k<CR>")
vim.keymap.set("n", "<c-j>", ":wincmd j<CR>")
vim.keymap.set("n", "<c-h>", ":wincmd h<CR>")
vim.keymap.set("n", "<c-l>", ":wincmd l<CR>")
vim.keymap.set("t", "<C-w>", "<C-\\><C-n><C-w>", { desc = "Window commands from terminal" })

vim.cmd(":map <Up> <Nop>")
vim.cmd(":map <Left> <Nop>")
vim.cmd(":map <Right> <Nop>")
vim.cmd(":map <Down> <Nop>")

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

-- Inline errors
vim.diagnostic.config({
	virtual_text = {
		prefix = "●", -- o '■', '▶', '»', oppure lascia vuoto ""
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
