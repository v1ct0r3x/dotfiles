return {
	{
		"anurag3301/nvim-platformio.lua",
		dependencies = {
			"akinsho/toggleterm.nvim",
			"nvim-lua/plenary.nvim",
			"folke/which-key.nvim",
			"nvim-treesitter/nvim-treesitter",
			"nvim-telescope/telescope.nvim",
			"nvim-telescope/telescope-ui-select.nvim",
		},
		event = "VeryLazy",
		cmd = {
			"Pioinit",
			"PioLSP",
			"Piorun",
			"Piomon",
			"Piolsserial",
			"Piolib",
			"Piocmdh",
			"Piocmdf",
			"Piodebug",
			"PioTermList",
		},
		keys = {
			{ "<leader>pi", "<cmd>Pioinit<cr>", desc = "PlatformIO: Init project" },
			{ "<leader>pr", "<cmd>Piorun<cr>", desc = "PlatformIO: Run" },
			{ "<leader>pb", "<cmd>Piorun build<cr>", desc = "PlatformIO: Build" },
			{ "<leader>pu", "<cmd>Piorun upload<cr>", desc = "PlatformIO: Upload" },
			{ "<leader>pc", "<cmd>Piorun clean<cr>", desc = "PlatformIO: Clean" },
			{ "<leader>pm", "<cmd>Piomon<cr>", desc = "PlatformIO: Serial Monitor" },
			{ "<leader>ps", "<cmd>Piolsserial<cr>", desc = "PlatformIO: List serial ports" },
			{ "<leader>pd", "<cmd>Piodebug<cr>", desc = "PlatformIO: Debug" },
			{ "<leader>pl", "<cmd>PioLSP<cr>", desc = "PlatformIO: Update clangd LSP" },
			{ "<leader>pt", "<cmd>PioTermList<cr>", desc = "PlatformIO: Terminal list" },
		},
		config = function()
			vim.g.pioConfig = {
				lsp = "clangd",
				clangd_source = "compiledb",
				picker_backend = "telescope",
				menu_key = "<leader>\\",
				debug = false,
			}
			require("platformio").setup(vim.g.pioConfig)
		end,
	},
}
