-- Register and enable the djls server configuration
vim.lsp.config.djls = {
	cmd = { "djls", "serve" },
	filetypes = { "htmldjango", "python" },
	root_markers = { "manage.py", "pyproject.toml", ".git" },
}
vim.lsp.enable("djls")

-- Helper to check if buffer belongs to a Django or Flask project
local function is_django_or_flask_project(path)
	return vim.fs.find({ "manage.py", "app.py", "wsgi.py" }, { path = path, upward = true })[1] ~= nil
end

-- Detect Django/Flask templates and robotics XML files before FileType events fire
vim.filetype.add({
	pattern = {
		[".*/templates/.*%.html"] = "htmldjango",
	},
	extension = {
		urdf = "xml",
		xacro = "xml",
		launch = "xml",
		html = function(path)
			if is_django_or_flask_project(vim.fs.dirname(path)) then
				return "htmldjango"
			end
			return "html"
		end,
	},
})
