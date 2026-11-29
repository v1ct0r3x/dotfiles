return {
	-- Main copilot.lua plugin
	{
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		event = "InsertEnter",
		config = function()
			require("copilot").setup({
				-- Suggestions disabled: completions handled by blink-cmp-copilot instead
				suggestion = { enabled = false },
				panel = { enabled = false },
				filetypes = {
					markdown = true,
					help = false,
					gitcommit = true,
					gitrebase = false,
					["."] = false,
				},
			})
		end,
	},

	-- blink.cmp source that surfaces Copilot suggestions in the completion menu
	{
		"saghen/blink.cmp",
		dependencies = { "giuxtaposition/blink-cmp-copilot" },
		opts = {
			sources = {
				default = { "lsp", "path", "snippets", "buffer", "copilot" },
				providers = {
					copilot = {
						name = "copilot",
						module = "blink-cmp-copilot",
						score_offset = 100, -- rank Copilot above other sources
						async = true,
					},
				},
			},
		},
	},
}
