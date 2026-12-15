return {
	{
		"juanedi/predawn.vim",
		priority = 1000,
	},
	{
		"blazkowolf/gruber-darker.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("gruber-darker").setup({
				on_highlights = function(hl, c)
					hl.Cursor = { fg = "#000000", bg = "#d9ba73" }
					hl.lCursor = { fg = "#000000", bg = "#d9ba73" }
					hl.TermCursor = { fg = "#000000", bg = "#d9ba73" }
				end,
			})
			-- vim.cmd("colorscheme gruber-darker")
		end,
	},

	{
		"oskarnurm/koda.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("koda").setup({
				on_highlights = function(hl, c)
					-- hl.ColorColumn = { bg = "lightgray" }
					-- hl.Cursor = { fg = "#000000", bg = "#d9ba73" }
					-- hl.lCursor = { fg = "#000000", bg = "#d9ba73" }
					-- hl.TermCursor = { fg = "#000000", bg = "#d9ba73" }
					-- hl.Visual = { fg = "#d9ba73", bg = "#383224" }
					-- hl.Cursor = { fg = "#000000", bg = "#86cd82" }
					-- hl.lCursor = { fg = "#000000", bg = "#86cd82" }
					-- hl.TermCursor = { fg = "#000000", bg = "#86cd82" }
					-- hl.Visual = { fg = "#86cd82", bg = "#283627" }
				end,
			})
			vim.cmd("colorscheme koda-dark")
		end,
	},

	{
		"metalelf0/black-metal-theme-neovim",
		lazy = false,
		priority = 1000,
		config = function()
			-- require("black-metal").setup({
			-- 	theme = "darkthrone",
			--
			-- 	highlights = {
			-- 		ColorColumn = { bg = "lightgray" },
			-- 		Cursor = { fg = "#000000", bg = "#00FFC8" },
			-- 		lCursor = { fg = "#000000", bg = "#00FFC8" },
			-- 		TermCursor = { fg = "#000000", bg = "#00FFC8" },
			-- 	},
			-- })
			--
			-- require("black-metal").load()

			-- vim.cmd(":hi statusline guibg=NONE")
		end,
	},
	{
		"Verf/deepwhite.nvim",
		lazy = false,
		priority = 1000,
	},

	{
		"vague-theme/vague.nvim",
		lazy = false,
		priority = 1000,

		-- config = function()
		-- 	require("vague").setup({
		-- 		--     transparent = false, -- If true, background is not set
		-- 		--     bold = false, -- Disable bold globally
		-- 		italic = false, -- Disable italic globally
		-- 		--     on_highlights = function(hl, colors) end,
		-- 		colors = {
		-- 			-- bg = "#141415",
		-- 			-- inactiveBg = "#1c1c24",
		-- 			-- fg = "#cdcdcd",
		-- 			-- floatBorder = "#878787",
		-- 			-- line = "#252530",
		-- 			-- comment = "#606079",
		-- 			-- builtin = "#b4d4cf",
		-- 			-- func = "#c48282",
		-- 			-- string = "#e8b589",
		-- 			-- property = "#c3c3d5",
		-- 			-- constant = "#aeaed1",
		-- 			-- parameter = "#bb9dbd",
		-- 			-- visual = "#333738",
		-- 			-- error = "#d8647e",
		-- 			-- warning = "#f3be7c",
		-- 			-- hint = "#7e98e8",
		-- 			-- operator = "#90a0b5",
		-- 			-- keyword = "#6e94b2",
		-- 			-- type = "#9bb4bc",
		-- 			-- search = "#405065",
		-- 			-- plus = "#7fa563",
		-- 			-- delta = "#f3be7c",
		-- 			-- string = "#e8b589",
		-- 			string = "#ffaa42",
		-- 			-- string = "#ffbb00",
		-- 			-- number = "#e8b589",
		-- 			number = "#ffaa42",
		-- 			-- number = "#ffbb00",
		-- 			builtin = "#ffffff",
		-- 			func = "#ffffff",
		-- 			parameter = "#ffffff",
		-- 			operator = "#ffffff",
		-- 			constant = "#ffffff",
		-- 			bg = "#000000",
		-- 			visual = "#29404D",
		-- 		},
		--
		-- 		on_highlights = function(hl, colors)
		-- 			hl.Cursor = { fg = "#000000", bg = "#ffffff" }
		-- 			hl.lCursor = { fg = "#000000", bg = "#ffffff" }
		-- 			hl.TermCursor = { fg = "#000000", bg = "#ffffff" }
		--
		-- 			hl.FlashBackdrop = { fg = "#444444" }
		-- 			hl.FlashLabel = { fg = "#00ffaa", bg = "NONE", bold = true }
		-- 			hl.FlashCurrent = { fg = "#ffffff", bg = "NONE", bold = true }
		-- 			hl.FlashMatch = { fg = "#ffffff", bg = "NONE", bold = true }
		--
		-- 			-- hl.Search = { fg = "#b0b0b0", bg = "NONE" }
		-- 			hl.Search = { fg = "#a64b4b", bg = "NONE" }
		-- 			hl.CurSearch = { fg = "#ff7373", bg = "NONE" }
		-- 			hl.IncSearch = { fg = "#b0b0b0", bg = "NONE" }
		-- 			hl.Substitute = { fg = "#00efff", bg = "NONE" }
		-- 		end,
		-- 	})
		-- 	-- vim.cmd([[colorscheme vague]])
		-- 	vim.cmd(":hi statusline guibg=NONE")
		-- end,
	},
}
