return {
	"saghen/blink.cmp",
	dependencies = {
		"rafamadriz/friendly-snippets",
		{
			"L3MON4D3/LuaSnip",
			version = "v2.*",
			config = function()
				local luasnip = require("luasnip")
				require("luasnip.loaders.from_vscode").lazy_load()
				luasnip.filetype_extend("python", { "django", "django-rest" })
				luasnip.filetype_extend("htmldjango", { "html" })
			end,
		},
	},
	version = "1.*",
	opts = {
		snippets = { preset = "luasnip" },
		keymap = {
			preset = "super-tab",
			["<Tab>"] = { "select_and_accept", "fallback" },
			["<S-Tab>"] = { "snippet_forward", "fallback" },
		},
		completion = { documentation = { auto_show = true } },
		sources = {
			default = { "lsp", "path", "snippets", "buffer" },
		},
		fuzzy = { implementation = "prefer_rust_with_warning" },
	},
	opts_extend = { "sources.default" },
}

-- Default keymaps:
-- 'super-tab' for mappings similar to vscode (tab to accept)
-- 'enter' for enter to accept
-- 'none' for no mappings
-- C-y to accept
-- C-space: Open menu or open docs if already open
-- C-n/C-p or Up/Down: Select next/previous item
-- C-e: Hide menu
-- C-k: Toggle signature help (if signature.enabled = true)
