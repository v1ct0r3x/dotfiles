-- Clear highlight on search item when pressing <Esc> in normal mode
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Copy whole file
vim.keymap.set("n", "<leader>ya", ":%y+<CR>", { desc = "Yank all file to clipboard" })

-- Save file with <leader>w
vim.keymap.set("n", "<leader>w", ":w<CR>", { desc = "Save file" })

-- Diagnostic menu
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

-- Exit terminal mode
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Navigate buffers
vim.keymap.set("n", "<leader>bn", ":bn<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader>bp", ":bp<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader>bl", ":bl<CR>", { desc = "Last buffer" })
vim.keymap.set("n", "<leader>bf", ":bf<CR>", { desc = "First buffer" })
vim.keymap.set("n", "<leader>bd", ":bd<CR>", { desc = "Close buffer" })
vim.keymap.set("n", "<leader>bd", ":bd<CR>", { desc = "Delete buffer" })
vim.keymap.set("n", "<leader>bc", ":close<CR>", { desc = "Close buffer/window" })
vim.keymap.set("n", "<leader>bw", ":bw<CR>", { desc = "Wipeout buffer completely" })

--  Use CTRL+<hjkl> to switch between windows
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- Use CTRL+SHIFT+<hjkl> to move windows
vim.keymap.set("n", "<C-S-h>", "<C-w>H", { desc = "Move window to the left" })
vim.keymap.set("n", "<C-S-l>", "<C-w>L", { desc = "Move window to the right" })
vim.keymap.set("n", "<C-S-j>", "<C-w>J", { desc = "Move window to the lower" })
vim.keymap.set("n", "<C-S-k>", "<C-w>K", { desc = "Move window to the upper" })

-- Run python files using uv with <leader>rp
local function run_python()
	local file = vim.fn.expand("%:p")
	local Terminal = require("toggleterm.terminal").Terminal
	local py_run = Terminal:new({
		cmd = "uv run " .. file,
		direction = "horizontal",
		close_on_exit = false,
	})
	py_run:toggle()
end

vim.keymap.set("n", "<leader>rp", run_python, { desc = "Run current Python file" })

-- Run Javascript files using node with <leader>rj
local function run_js()
	local file = vim.fn.expand("%:p")
	local Terminal = require("toggleterm.terminal").Terminal
	local js_run = Terminal:new({
		cmd = "node " .. file,
		direction = "horizontal",
		close_on_exit = false,
	})
	js_run:toggle()
end

vim.keymap.set("n", "<leader>rj", run_js, { desc = "Run current Javascript file" })

-- Run C files with <leader>rc
local function run_c()
	local file = vim.fn.expand("%:p")
	local out = vim.fn.expand("%:p:r") -- filename without extension
	local Terminal = require("toggleterm.terminal").Terminal
	local c_run = Terminal:new({
		cmd = string.format("gcc -Wall -Wextra %s -o %s && %s", file, out, out),
		direction = "horizontal",
		close_on_exit = false,
	})
	c_run:toggle()
end
vim.keymap.set("n", "<leader>rc", run_c, { desc = "Run current C file" })

-- Run C++ files with <leader>rx
local function run_cpp()
	local file = vim.fn.expand("%:p")
	local out = vim.fn.expand("%:p:r")
	local Terminal = require("toggleterm.terminal").Terminal
	local cpp_run = Terminal:new({
		cmd = string.format("g++ -Wall -Wextra -std=c++20 %s -o %s && %s", file, out, out),
		direction = "horizontal",
		close_on_exit = false,
	})
	cpp_run:toggle()
end
vim.keymap.set("n", "<leader>rx", run_cpp, { desc = "Run current C++ file" })

-- Open oil
vim.keymap.set("n", "-", "<cmd>Oil .<CR>", { desc = "Open Oil file manager" })
vim.keymap.set("n", "<leader>fm", function()
	require("oil").open_float()
end, { desc = "Open Oil file manager" })

-- Copilot
vim.keymap.set("n", "<leader>cp", "<cmd>Copilot panel<CR>", { desc = "Copilot panel" })
vim.keymap.set("n", "<leader>ce", "<cmd>Copilot enable<CR>", { desc = "Copilot enable" })
vim.keymap.set("n", "<leader>cd", "<cmd>Copilot disable<CR>", { desc = "Copilot disable" })
vim.keymap.set("n", "<leader>cs", "<cmd>Copilot status<CR>", { desc = "Copilot status" })
