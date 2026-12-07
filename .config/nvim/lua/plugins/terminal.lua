-- Floating terminal
return {
	"akinsho/toggleterm.nvim",
	version = "*",
	enable = false,
	config = function()
		local Terminal = require("toggleterm.terminal").Terminal

		-- Persistent floating terminal (id=1), starts in insert mode
		local float_term = Terminal:new({
			id = 1,
			direction = "float",
			start_in_insert = true,
			close_on_exit = true,
			float_opts = { border = "curved" },
		})

		local toggle_smart = function()
			float_term:toggle()
			vim.cmd("startinsert")
		end

		-- Normal mode mapping
		-- vim.keymap.set("n", "<leader>tt", toggle_smart, { desc = "Toggle smart floating terminal" })
		--
		-- -- Terminal mode mapping: switch to normal mode and toggle
		-- vim.keymap.set(
		-- 	"t",
		-- 	"<leader>tt",
		-- 	[[<C-\><C-n>:lua require("toggleterm.terminal").get(1):toggle()<CR>i]],
		-- 	{ desc = "Toggle smart floating terminal in insert" }
		-- )
	end,
}
