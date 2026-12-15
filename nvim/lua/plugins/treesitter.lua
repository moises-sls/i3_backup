-- return {
--     'nvim-treesitter/nvim-treesitter',
--     lazy = false,
--     build = ':TSUpdate',
--     config = function()
--         local langs = { "markdown", "markdown_inline", "r", "rnoweb", "yaml", "latex", "csv" }
--         require("nvim-treesitter").install(langs)
--
--         vim.api.nvim_create_autocmd("FileType", {
--             pattern = langs,
--             callback = function()
--                 vim.treesitter.start()
--             end,
--         })
--     end,
-- }

return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local langs = { "markdown", "markdown_inline", "r", "rnoweb", "yaml", "latex", "csv" }
		require("nvim-treesitter").install(langs)

		-- Ativa o Treesitter e o Folding baseado em sintaxe para Markdown e Rmd
		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "markdown", "rmd", "rnoweb" },
			callback = function()
				-- Inicia o destaque de sintaxe do Treesitter
				vim.treesitter.start()

				-- Configura o Neovim para usar a árvore de sintaxe do Treesitter no folding
				vim.opt_local.foldmethod = "expr"
				vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"

				-- Mantém todos os blocos abertos por padrão ao carregar o arquivo
				vim.opt_local.foldlevel = 99
			end,
		})
	end,
}
