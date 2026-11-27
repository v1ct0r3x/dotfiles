-- Register the djls server configuration
vim.lsp.config.djls = {
	cmd = { "djls", "serve" },
	-- Keep djls focused on htmldjango; let Pyright handle python & html-lsp handle generic HTML
	filetypes = { "htmldjango" },
	root_markers = { "manage.py", "pyproject.toml", ".git" },
}

-- Pattern matching for Django template files
vim.filetype.add({
	pattern = {
		[".*/templates/.*%.html"] = "htmldjango",
	},
})

-- Helper to check if buffer belongs to a Django root
local function is_django_project(path)
	local current = path
	while current and current ~= "/" do
		if vim.fn.filereadable(current .. "/manage.py") == 1 then
			return true
		end
		local parent = vim.fn.fnamemodify(current, ":h")
		if parent == current then
			break
		end
		current = parent
	end
	return false
end

-- Auto-enable djls when entering a Django template buffer
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = "*.html",
	callback = function(args)
		local file_dir = vim.fn.fnamemodify(args.file, ":p:h")
		if is_django_project(file_dir) then
			vim.bo[args.buf].filetype = "htmldjango"
			vim.lsp.enable("djls")
		end
	end,
})
