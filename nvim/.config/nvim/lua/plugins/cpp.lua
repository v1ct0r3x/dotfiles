return {
	{
		"p00f/clangd_extensions.nvim",
		ft = { "c", "cpp", "objc", "objcpp" },
		opts = {},
		keys = {
			{ "<leader>ch", "<cmd>ClangdSwitchSourceHeader<cr>", desc = "Switch C/C++ Source/Header" },
		},
	},
	{
		"Civitasv/cmake-tools.nvim",
		ft = { "c", "cpp", "cmake" },
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {},
		keys = {
			{ "<leader>cb", "<cmd>CMakeBuild<cr>", desc = "CMake Build" },
			{ "<leader>cr", "<cmd>CMakeRun<cr>", desc = "CMake Run" },
			{ "<leader>cg", "<cmd>CMakeGenerate<cr>", desc = "CMake Generate" },
		},
	},
}
