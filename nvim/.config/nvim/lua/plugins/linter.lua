return {
	"mfussenegger/nvim-lint",
	dependencies = { "WhoIsSethDaniel/mason-tool-installer.nvim" },
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local lint = require("lint")

		lint.linters_by_ft = {
			-- ruff LSP handles Python diagnostics; avoid duplicate diagnostics from nvim-lint
			html = { "htmlhint" },
			htmldjango = { "djlint" },
			css = { "stylelint" },
			javascript = { "eslint_d" },
			typescript = { "eslint_d" },
			javascriptreact = { "eslint_d" },
			typescriptreact = { "eslint_d" },
			scss = { "stylelint" },

			lua = { "luacheck" },

			c = { "cpplint" },
			cpp = { "cpplint" },
		}

		lint.linters.cpplint.args = vim.list_extend({ "--filter=-legal/copyright" }, lint.linters.cpplint.args or {})
		vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
			callback = function()
				lint.try_lint()
			end,
		})
	end,
}
