-- Syntax highlighting and indentation based on language
return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	config = function()
		local config = require("nvim-treesitter.configs")

		config.setup({
			auto_install = true,
			ensure_installed = {
				"lua",
				"javascript",
				"typescript",
				"python",
				"c",
				"cpp",
				"rust",
				"toml",
				"json",
				"html",
				"css",
				"tsx",
				"norg",
				"scss",
				"svelte",
				"typst",
				"vue",
				"regex",
			},
			-- Keep Neovim's bundled `markdown`/`markdown_inline` parsers and skip `latex`
			ignore_install = { "latex", "markdown", "markdown_inline" },
			highlight = { enable = true, disable = { "latex" } },
			indent = { enable = true },
		})

		-- Folding (native Neovim Treesitter foldexpr)
		vim.opt.foldmethod = "expr"
		vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
		vim.opt.foldlevel = 99
	end,
}
