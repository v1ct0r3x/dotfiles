return {
	{
		"dmmulroy/ts-error-translator.nvim",
		ft = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
		opts = {},
	},
	{
		"luckasRanarison/tailwind-tools.nvim",
		name = "tailwind-tools",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-telescope/telescope.nvim",
			"neovim/nvim-lspconfig",
		},
		ft = { "html", "htmldjango", "css", "scss", "javascriptreact", "typescriptreact" },
		opts = {
			server = {
				override = false,
			},
		},
		keys = {
			{ "<leader>tw", "<cmd>TailwindConcealToggle<cr>", desc = "Toggle Tailwind Conceal" },
			{ "<leader>ts", "<cmd>TailwindSort<cr>", desc = "Sort Tailwind Classes" },
		},
	},
}
