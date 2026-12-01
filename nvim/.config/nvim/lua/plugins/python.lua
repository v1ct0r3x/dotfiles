return {
	{
		"linux-cultist/venv-selector.nvim",
		dependencies = {
			"neovim/nvim-lspconfig",
			"nvim-telescope/telescope.nvim",
		},
		ft = "python",
		opts = {},
		keys = {
			{ "<leader>vs", "<cmd>VenvSelect<cr>", desc = "Select Python VirtualEnv" },
		},
	},
}
