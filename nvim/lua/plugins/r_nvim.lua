return {
	"R-nvim/R.nvim",
	lazy = false,
	version = "1.0",
	config = function()
		---@type RConfigUserOpts
		local opts = {
			hook = {
				on_filetype = function()
					vim.keymap.set("n", "<C-CR>", "<Plug>RDSendLine", { buffer = true, remap = true, desc = "" })
					vim.keymap.set("v", "<C-CR>", "<Plug>RSendSelection", { buffer = true, remap = true, desc = "" })
				end,
			},

			r_ls = {
				completion = false,
				hover = false,
				signature = false,
				implementation = false,
				definition = false,
				references = false,
				document_highlight = false,
				document_symbol = false,
				workspace_symbol = false,
				rename = false,
			},

			R_args = { "--quiet", "--no-save" },
			min_editor_width = 72,
			-- rconsole_width = 78,
			rconsole_width = 0,
			objbr_mappings = {
				c = "class",
				["<localleader>gg"] = "head({object}, n = 15)",
				v = function()
					require("r.browser").toggle_view()
				end,
			},
			disable_cmds = {
				"RClearConsole",
				"RCustomStart",
				"RSPlot",
				"RSaveClose",
			},
		}
		if vim.env.R_AUTO_START == "true" then
			opts.auto_start = "on startup"
			opts.objbr_auto_start = true
		end
		require("r").setup(opts)

		-- make plot region
		vim.keymap.set("n", "<leader>rf", function()
			vim.cmd("normal \\rf")

			vim.defer_fn(function()
				vim.cmd("normal \\ro")

				vim.cmd("wincmd j")

				vim.cmd("vnew")

				vim.cmd("vertical resize -18")

				vim.cmd("horizontal resize 18")

				vim.cmd("wincmd k")

				vim.cmd("wincmd h")
			end, 400)
		end)

		vim.keymap.set("n", "<leader>rq", function()
			vim.cmd("normal \\rq")

			for _, win in ipairs(vim.api.nvim_list_wins()) do
				local buf = vim.api.nvim_win_get_buf(win)
				local buf_name = vim.api.nvim_buf_get_name(buf)
				if buf_name:match("%.R$") or buf_name:match("%.r$") then
					vim.api.nvim_set_current_win(win)
					break
				end
			end

			vim.cmd("only")
		end)
	end,
}
