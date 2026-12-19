return {
	{
		"sammaji/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		ft = { "markdown" },
		opts = {
			theme = "dark",
			theme_css = vim.fn.expand("~/.config/nvim/mkdp-theme.css"),
		},
		keys = {
			{
				"<leader>mp",
				"<cmd>MarkdownPreviewToggle<cr>",
				desc = "Markdown Preview",
			},
		},
	},
}
