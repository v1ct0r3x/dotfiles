return {
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"WhoIsSethDaniel/mason-tool-installer.nvim",
			"neovim/nvim-lspconfig",
		},
		opts = {
			automatic_enable = true,
		},
	},

	{
		"neovim/nvim-lspconfig",

		config = function()
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("lsp_attach_config", { clear = true }),
				callback = function(args)
					local client = vim.lsp.get_client_by_id(args.data.client_id)
					if client == nil then
						return
					end
					if client.name == "ruff" then
						-- Disable hover in favor of Pyright
						client.server_capabilities.hoverProvider = false
					end
					if client:supports_method("textDocument/inlayHint") then
						vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
					end
				end,
				desc = "LSP: Disable Ruff hover and enable inlay hints",
			})

			vim.keymap.set("n", "<leader>th", function()
				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
			end, { desc = "Toggle LSP inlay hints" })

			vim.lsp.config.clangd = {
				cmd = {
					"clangd",
					"--background-index",
					"--clang-tidy",
					"--header-insertion=iwyu",
					"--completion-style=detailed",
					"--query-driver=/usr/bin/*gcc*,/usr/bin/*g++*,/usr/bin/arm-none-eabi-*",
				},
			}

			vim.lsp.config.lemminx = {
				settings = {
					xml = {
						format = {
							enabled = true,
							splitAttributes = false,
							joinCommentLines = false,
						},
						validation = {
							enabled = true,
						},
					},
				},
			}

			vim.lsp.config.lua_ls = {
				settings = {
					Lua = {
						diagnostics = { globals = { "vim", "hl" } },
					},
				},
			}

			-- Keep HTML, Emmet, and Tailwind LSPs active in Django templates
			vim.lsp.config.html = {
				filetypes = { "html", "htmldjango", "templ" },
			}
			vim.lsp.config.emmet_ls = {
				filetypes = {
					"css",
					"eruby",
					"html",
					"htmldjango",
					"javascriptreact",
					"less",
					"sass",
					"scss",
					"pug",
					"typescriptreact",
				},
			}
			vim.lsp.config.tailwindcss = {
				filetypes = {
					"html",
					"htmldjango",
					"css",
					"scss",
					"javascript",
					"javascriptreact",
					"typescript",
					"typescriptreact",
				},
				settings = {
					tailwindCSS = {
						classAttributes = { "class", "className", "ngClass", "class:list" },
						experimental = {
							classRegex = {
								{ "cva\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
								{ "cx\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)" },
								{ "cn\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)" },
								{ "clsx\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)" },
							},
						},
					},
				},
			}
		end,
	},
}
