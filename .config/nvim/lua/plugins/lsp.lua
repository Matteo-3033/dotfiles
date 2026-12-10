return {
	"neovim/nvim-lspconfig",
	lazy = false,
	dependencies = {
		"williamboman/mason.nvim",
		"saghen/blink.cmp",
	},

	config = function()
		local capabilities = require("blink.cmp").get_lsp_capabilities()

		vim.lsp.config("*", {
			capabilities = capabilities,
		})

		vim.lsp.config("basedpyright", {
			-- resolved per project, when the server starts
			before_init = function(_, config)
				config.settings = config.settings or {}
				config.settings.python = config.settings.python or {}
				config.settings.python.pythonPath = require("python-path").get(config.root_dir)
			end,
			settings = {
				basedpyright = {
					analysis = {
						typeCheckingMode = "basic",
						autoSearchPaths = true,
						useLibraryCodeForTypes = true,
						diagnosticMode = "workspace",
					},
				},
			},
		})

		vim.lsp.enable({
			"ts_ls",
			"eslint",
			"html",
			"cssls",
			"jsonls",
			"basedpyright",
			"ruff",
			"lua_ls",
			"clangd",
		})

		-- get info
		vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "LSP Hover" })
		-- go to definition
		vim.keymap.set("n", "<leader>gd", function()
			Snacks.picker.lsp_definitions()
		end, { desc = "LSP Go to Definition" })
		-- go to references
		vim.keymap.set("n", "<leader>gr", function()
			Snacks.picker.lsp_references()
		end, { desc = "LSP References" })
		-- rename symbol
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "LSP Rename Symbol" })
		-- get code actions
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "LSP Code Action" })
		-- toggle inlay hints
		vim.keymap.set("n", "<leader>uh", function()
			vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
		end, { desc = "Toggle Inlay Hints" })
	end,
}
