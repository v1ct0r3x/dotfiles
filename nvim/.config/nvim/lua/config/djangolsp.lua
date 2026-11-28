-- Register and enable the djls server configuration
vim.lsp.config.djls = {
	cmd = { "djls", "serve" },
	filetypes = { "htmldjango", "python" },
	root_markers = { "manage.py", "pyproject.toml", ".git" },
}
vim.lsp.enable("djls")

-- Helper to check if buffer belongs to a Django root
local function is_django_project(path)
	return vim.fs.find("manage.py", { path = path, upward = true })[1] ~= nil
end

-- Detect Django template files before FileType events fire
vim.filetype.add({
	pattern = {
		[".*/templates/.*%.html"] = "htmldjango",
	},
	extension = {
		html = function(path)
			if is_django_project(vim.fs.dirname(path)) then
				return "htmldjango"
			end
			return "html"
		end,
	},
})
