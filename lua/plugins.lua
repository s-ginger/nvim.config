-- Plugins add
vim.pack.add({
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/nvim-mini/mini.pick",
	"https://github.com/neovim/nvim-lspconfig",
    "https://github.com/RostislavArts/naysayer.nvim.git",
})

-- Icons Setup
require("nvim-web-devicons").setup({})

-- Lualine
require("lualine").setup({
	sections = {
		lualine_a = {
			"mode",
		},

		lualine_b = {
			{
				function()
					return vim.fn.fnamemodify(vim.fn.getcwd(), ":~")
				end,
				icon = "",
				separator = "",
			},
		},

		lualine_c = {
			"filename",
		},

		lualine_x = {
			"filetype",
		},

		lualine_y = {
			"progress",
		},

		lualine_z = {
			"location",
		},
	},
})

-- Oil setup
require("oil").setup({
	columns = { "icon" },
	keymaps = {
		["<C-h>"] = false,
		["<M-h>"] = "actions.select_split"
	},
	view_options = {
		show_hidden = true,
	}
})

-- Mini.pick setup
require("mini.pick").setup({
	options = {
		use_cache = true,
	}
})
