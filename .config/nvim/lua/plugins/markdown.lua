-- Markdown visual rendering inside Neovim
return {
	"MeanderingProgrammer/render-markdown.nvim",
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	ft = { "markdown" },
	cmd = { "RenderMarkdown" },
	keys = {
		{ "<leader>mr", "<cmd>RenderMarkdown toggle<CR>", desc = "Toggle Markdown Render" },
	},
	opts = {
		-- `latex` parser is excluded in treesitter.lua and tectonic is not installed
		latex = { enabled = false },
	},
}
