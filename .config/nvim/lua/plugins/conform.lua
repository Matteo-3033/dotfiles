-- Async formatting on save (replaces none-ls)
return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>f",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			mode = { "n", "v" },
			desc = "Format file or range",
		},
	},
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "ruff_organize_imports", "ruff_format" },
			c = { "clang-format" },
			cpp = { "clang-format" },
			sql = { "sleek" },
			javascript = { "prettier" },
			typescript = { "prettier" },
			javascriptreact = { "prettier" },
			typescriptreact = { "prettier" },
			json = { "prettier" },
			yaml = { "prettier" },
			html = { "prettier" },
			css = { "prettier" },
			markdown = { "prettier" },
			rust = { lsp_format = "fallback" },
		},
		formatters = {
			sleek = {
				command = "sleek",
				args = {
					"--indent-spaces",
					"4",
					"--uppercase",
					"true",
					"--lines-between-queries",
					"2",
					"--trailing-newline",
					"true",
				},
			},
			prettier = {
				prepend_args = {
					"--tab-width",
					"4",
					"--print-width",
					"120",
					"--arrow-parens",
					"avoid",
					"--trailing-comma",
					"none",
				},
			},
		},
		format_on_save = {
			timeout_ms = 2000,
			lsp_format = "fallback",
		},
	},
}
