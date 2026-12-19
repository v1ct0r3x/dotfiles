local inline_patched = false

local function toggle_markdown_images()
	local ok, snacks = pcall(require, "snacks")
	if not ok or not snacks.image then
		vim.notify("snacks.nvim image module is not available", vim.log.levels.WARN)
		return
	end

	-- Prevent snacks.image's on_lines callback from re-rendering after toggling off.
	if not inline_patched then
		inline_patched = true
		local orig_update = snacks.image.inline.update
		snacks.image.inline.update = function(self, ...)
			if vim.b[self.buf].md_image_preview == false then
				return
			end
			return orig_update(self, ...)
		end
	end

	local buf = vim.api.nvim_get_current_buf()
	if vim.b[buf].md_image_preview then
		vim.b[buf].md_image_preview = false
		vim.b[buf].snacks_image_attached = false
		pcall(vim.api.nvim_del_augroup_by_name, "snacks.image.inline." .. buf)
		pcall(vim.api.nvim_del_augroup_by_name, "snacks.image.doc." .. buf)
		snacks.image.placement.clean(buf)
		if snacks.image.doc.hover_close then
			pcall(snacks.image.doc.hover_close)
		end
		vim.notify("Markdown image preview: OFF", vim.log.levels.INFO)
	else
		vim.b[buf].md_image_preview = true
		vim.b[buf].snacks_image_attached = false
		snacks.image.doc.attach(buf)
		vim.notify("Markdown image preview: ON", vim.log.levels.INFO)
	end
end

return {
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" },
		ft = { "markdown" },
		opts = {},
		keys = {
			{
				"<leader>mi",
				toggle_markdown_images,
				ft = "markdown",
				desc = "Toggle Markdown Image Preview",
			},
		},
		config = function(_, opts)
			require("render-markdown").setup(opts)
			vim.api.nvim_create_user_command("MarkdownImageToggle", toggle_markdown_images, {
				desc = "Toggle inline/floating image preview in the current markdown buffer",
			})
		end,
	},
}
