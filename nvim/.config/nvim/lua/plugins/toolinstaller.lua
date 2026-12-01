return {
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		opts = {
			ensure_installed = {
				-- LSP
				"pyright",
				"ruff",

				"typescript-language-server",
				"html-lsp",
				"css-lsp",
				"tailwindcss-language-server",
				"emmet-ls",
				"json-lsp",

				"clangd",
				"neocmakelsp",

				"yaml-language-server",
				"lemminx",
				"dockerls",
				"docker-compose-language-service",

				"lua-language-server",

				"qmlls",

				-- Formatters / Linters
				"djlint",
				"prettier",
				"clang-format",
				"stylua",

				-- Linters
				-- "ruff",

				"eslint_d",
				"htmlhint",
				"stylelint",
				"luacheck",

				"cpplint",

				"markdownlint-cli2",
				"markdown-toc",
			},
		},
	},
}
