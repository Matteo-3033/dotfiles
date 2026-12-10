-- Catppuccin colorscheme
return {
	"catppuccin/nvim",
	name = "catppuccin",
	lazy = false,
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			flavour = "macchiato",
			integrations = {
				blink_cmp = true,
				dap = true,
				dap_ui = true,
				flash = true,
				gitsigns = true,
				lsp_trouble = true,
				mason = true,
				mini = { enabled = true },
				noice = true,
				render_markdown = true,
				snacks = { enabled = true },
				treesitter = true,
				which_key = true,
			},
		})
		vim.cmd.colorscheme("catppuccin")
	end,
}
