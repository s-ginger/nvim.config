
vim.pack.add({
				'https://github.com/nvim-tree/nvim-web-devicons',
				'https://github.com/nvim-lualine/lualine.nvim'
})

require("nvim-web-devicons").setup({})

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
