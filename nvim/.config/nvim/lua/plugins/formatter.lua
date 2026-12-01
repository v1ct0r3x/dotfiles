return {
	{
		"stevearc/conform.nvim",
		dependencies = { "WhoIsSethDaniel/mason-tool-installer.nvim" },
		opts = {
			formatters_by_ft = {
				python = { "ruff_fix", "ruff_organize_imports", "ruff_format" },
				javascript = { "prettier", "eslint_d" },
				typescript = { "prettier", "eslint_d" },
				javascriptreact = { "prettier", "eslint_d" },
				typescriptreact = { "prettier", "eslint_d" },
				html = { "prettier" },
				htmldjango = { "djlint" },
				css = { "prettier" },
				scss = { "prettier" },
				json = { "prettier" },
				c = { "clang_format" },
				cpp = { "clang_format" },
				rust = { "rustfmt" },
				lua = { "stylua" },
				markdown = { "prettier", "markdownlint-cli2", "markdown-toc" },
			},
			formatters = {
				clang_format = {
					prepend_args = { "-style={SpacesBeforeTrailingComments: 2}" },
				},
			},
			format_on_save = {
				timeout_ms = 1500,
				lsp_format = "fallback",
			},
		},
	},
}
