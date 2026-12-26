local map = vim.keymap.set
local pick = require("mini.pick")

-- Write and quit
map("n", "<leader>w", "<CMD>w<CR>", { silent = true, desc = "Write file" })
map("n", "<leader>q", "<CMD>q<CR>", { silent = true, desc = "Quit" })

-- Redo
map("n", "U", "<C-r>", { silent = true, desc = "Redo" })

-- Swap between split buffers
map("n", "<C-h>", "<C-w>h", { silent = true, desc = "Move to left split" })
map("n", "<C-j>", "<C-w>j", { silent = true, desc = "Move to below split" })
map("n", "<C-k>", "<C-w>k", { silent = true, desc = "Move to above split" })
map("n", "<C-l>", "<C-w>l", { silent = true, desc = "Move to right split" })

map("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
map("n", "<leader>-", require("oil").toggle_float, { desc = "Toggle Oil float" })

map("n", "<A-j>", ":m .+1<CR>==")
map("n", "<A-k>", ":m .-2<CR>==")

map("n", "<A-Down>", ":m .+1<CR>==")
map("n", "<A-Up>", ":m .-2<CR>==")

map("v", "<A-j>", ":m '>+1<CR>gv=gv")
map("v", "<A-k>", ":m '<-2<CR>==")

map("v", "<A-Down>", ":m '>+1<CR>gv=gv")
map("v", "<A-Up>", ":m '<-2<CR>==")

-- Find files
map("n", "<leader>ff", function()
	pick.builtin.files()
end, { desc = "Find files" })

-- Search text in project
map("n", "<leader>fg", function()
	pick.builtin.grep_live()
end, { desc = "Live grep" })

-- Find open buffers
map("n", "<leader>fb", function()
	pick.builtin.buffers()
end, { desc = "Find buffers" })

-- Find help
map("n", "<leader>fh", function()
	pick.builtin.help()
end, { desc = "Find help" })
