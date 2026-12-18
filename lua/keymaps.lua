local map = vim.keymap.set
-- Write and quit
map("n", "<leader>w", ":w<cr>", { silent = true })
map("n", "<leader>q", ":q<cr>", { silent = true })

-- Redo
map("n", "U", "<c-r>", { silent = true })

-- Swap between split buffers
map("n", "<C-h>", ":wincmd h<CR>", { silent = true, desc = "Move to left split" })
map("n", "<C-j>", ":wincmd j<CR>", { silent = true, desc = "Move to below split" })
map("n", "<C-k>", ":wincmd k<CR>", { silent = true, desc = "Move to above split" })
map("n", "<C-l>", ":wincmd l<CR>", { silent = true, desc = "Move to right split" })

map("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

map("n", "<space>-", require("oil").toggle_float)


-- Find files
map("n", "<leader>ff", function()
	MiniPick.builtin.files()
end, { desc = "Find files" })

-- Search text in project
map("n", "<leader>fg", function()
	MiniPick.builtin.grep_live()
end, { desc = "Live grep" })

-- Find open buffers
map("n", "<leader>fb", function()
	MiniPick.builtin.buffers()
end, { desc = "Find buffers" })

-- Find help
map("n", "<leader>fh", function()
	MiniPick.builtin.help()
end, { desc = "Find help" })

-- Resume previous picker
--map("n", "<leader>fr", function()
--	MiniPick.builtin.resume()
--end, { desc = "Resume picker" })

-- Find commands
--map("n", "<leader>fc", function()
--	MiniPick.pickers.commands()
--end, { desc = "Find commands" })
