return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	---@type snacks.Config
	opts = {
		bigfile = { enabled = true },
		dashboard = {
			enabled = true,
			sections = {
				{ section = "header" },
				{
					pane = 2,
					section = "terminal",
					cmd = "colorscript -e square",
					height = 5,
					padding = 1,
				},
				{ section = "keys", gap = 1, padding = 1 },
				{
					pane = 2,
					icon = { "", hl = "title" },
					title = "Recent Files",
					section = "recent_files",
					cwd = true,
					indent = 2,
					padding = 1,
				},
				{
					pane = 2,
					icon = { "", hl = "title" },
					title = "Projects",
					section = "projects",
					indent = 2,
					padding = 1,
				},
				{
					pane = 2,
					icon = { "", hl = "title" },
					title = "Git Status",
					section = "terminal",
					enabled = function()
						return Snacks.git.get_root() ~= nil
					end,
					cmd = "git status --short --branch --renames",
					height = 5,
					padding = 1,
					ttl = 5 * 60,
					indent = 3,
				},
				{ section = "startup" },
			},
		},
		explorer = { enabled = true },
		image = {
			enabled = true,
			doc = {
				enabled = true,
				inline = true,
				float = true,
			},
		},
		indent = {
			indent = {
				priority = 1,
				enabled = true, -- enable indent guides
				char = "│",
				only_scope = false, -- only show indent guides of the scope
				only_current = false, -- only show indent guides in the current window
				hl = "SnacksIndent", ---@type string|string[] hl groups for indent guides
				-- can be a list of hl groups to cycle through
				-- hl = {
				--     "SnacksIndent1",
				--     "SnacksIndent2",
				--     "SnacksIndent3",
				--     "SnacksIndent4",
				--     "SnacksIndent5",
				--     "SnacksIndent6",
				--     "SnacksIndent7",
				--     "SnacksIndent8",
				-- },
			},
			animate = {
				enabled = vim.fn.has("nvim-0.10") == 1,
				style = "out",
				easing = "linear",
				duration = {
					step = 20, -- ms per step
					total = 500, -- maximum duration
				},
			},
			scope = {
				enabled = true, -- enable highlighting the current scope
				-- Sync scope detection to avoid a treesitter/highlighter race on buffer enter
				async = false,
				priority = 200,
				char = "│",
				underline = false, -- underline the start of the scope
				only_current = false, -- only show scope in the current window
				hl = "SnacksIndentScope", ---@type string|string[] hl group for scopes
			},
			chunk = {
				-- when enabled, scopes will be rendered as chunks, except for the
				-- top-level scope which will be rendered as a scope.
				enabled = false,
				-- only show chunk scopes in the current window
				only_current = false,
				priority = 200,
				hl = "SnacksIndentChunk", ---@type string|string[] hl group for chunk scopes
				char = {
					corner_top = "┌",
					corner_bottom = "└",
					-- corner_top = "╭",
					-- corner_bottom = "╰",
					horizontal = "─",
					vertical = "│",
					arrow = ">",
				},
			},
			-- filter for buffers to enable indent guides
			filter = function(buf, win)
				return vim.g.snacks_indent ~= false and vim.b[buf].snacks_indent ~= false and vim.bo[buf].buftype == ""
			end,
		},
		input = { enabled = true },
		picker = {
			enabled = true,
			-- Replace `vim.ui.select` (instead of telescope-ui-select)
			ui_select = true,
			-- Esc closes the picker instead of just leaving insert mode
			win = {
				input = { keys = { ["<Esc>"] = { "close", mode = { "n", "i" } } } },
			},
			sources = {
				-- ".git" is already excluded by the finder by default.
				files = { exclude = { "node_modules", "build", "*.class" } },
				grep = { exclude = { "node_modules", "build", "*.class" } },
				explorer = {
					actions = {
						explorer_find_files = function()
							Snacks.picker.files()
						end,
						-- Focus document without closing explorer
						explorer_focus_main = function(picker)
							vim.api.nvim_set_current_win(picker.main)
						end,
						-- Close explorer (overrides default <c-n>)
						explorer_toggle = function(picker)
							picker:close()
						end,
					},
					win = {
						-- Match list keymaps when searching in the explorer input
						input = {
							keys = {
								["<Esc>"] = { "explorer_focus_main", mode = { "n", "i" } },
								["<c-n>"] = { "explorer_toggle", mode = { "n", "i" } },
							},
						},
						list = {
							keys = {
								-- Open file picker from explorer (overrides default list_up)
								["<c-p>"] = "explorer_find_files",
								-- Jump directly back to document (skip explorer input)
								["<c-w>w"] = "explorer_focus_main",
								-- Focus document without closing explorer
								["<Esc>"] = "explorer_focus_main",
								-- Close explorer so global <C-n> toggle works inside it
								["<c-n>"] = "explorer_toggle",
							},
						},
					},
				},
			},
		},
		notifier = { enabled = true },
		quickfile = { enabled = false },
		scope = { enabled = true },
		scroll = { enabled = true },
		statuscolumn = { enabled = true },
		words = { enabled = true },
		terminal = {
			enabled = true,
			bo = {
				filetype = "snacks_terminal",
			},
			wo = {},
			stack = true, -- when enabled, multiple split windows with the same position will be stacked together (useful for terminals)
			keys = {
				term_normal = {
					"<esc>",
					function(self)
						self.esc_timer = self.esc_timer or (vim.uv or vim.loop).new_timer()
						if self.esc_timer:is_active() then
							self.esc_timer:stop()
							vim.cmd("stopinsert")
						else
							self.esc_timer:start(200, 0, function() end)
							return "<esc>"
						end
					end,
					mode = "t",
					expr = true,
					desc = "Double escape to normal mode",
				},
			},
		},
	},
	keys = {
		{
			"<leader>gg",
			function()
				Snacks.lazygit()
			end,
			desc = "LazyGit",
		},
		{
			"<C-n>",
			function()
				Snacks.explorer()
			end,
			desc = "File Explorer",
		},
		{
			"<leader>e",
			function()
				Snacks.explorer()
			end,
			desc = "File Explorer",
		},
		{
			"<C-p>",
			function()
				Snacks.picker.files()
			end,
			desc = "Find Files",
		},
		{
			"<leader>lg",
			function()
				Snacks.picker.grep()
			end,
			desc = "Live Grep",
		},
		{
			"<leader>t",
			function()
				Snacks.terminal()
			end,
			desc = "Terminal",
		},
	},
	config = function(_, opts)
		require("snacks").setup(opts)
		-- Workaround for snacks.nvim #2634: kitty images vanish when switching back to a hidden buffer.
		-- Debounce per-buffer BufEnter clean()+attach() so rapid bursts don't cancel in-flight renders.
		local reload_timers = {} ---@type table<number, uv.uv_timer_t>
		vim.api.nvim_create_autocmd("BufEnter", {
			group = vim.api.nvim_create_augroup("snacks-image-reload-fix", { clear = true }),
			callback = function(ev)
				if vim.bo[ev.buf].filetype ~= "image" then
					return
				end
				local timer = reload_timers[ev.buf]
				if timer and not timer:is_closing() then
					timer:stop()
					timer:close()
				end
				timer = (vim.uv or vim.loop).new_timer()
				reload_timers[ev.buf] = timer
				timer:start(
					50,
					0,
					vim.schedule_wrap(function()
						timer:stop()
						timer:close()
						reload_timers[ev.buf] = nil
						if not vim.api.nvim_buf_is_valid(ev.buf) or vim.bo[ev.buf].filetype ~= "image" then
							return
						end
						Snacks.image.placement.clean(ev.buf)
						-- clean() removes the terminal image while img.sent stays true; reset it to retransmit.
						local ok, img = pcall(Snacks.image.image.new, vim.api.nvim_buf_get_name(ev.buf))
						if ok and img then
							img.sent = false
						end
						Snacks.image.buf.attach(ev.buf)
					end)
				)
			end,
		})
	end,
}
