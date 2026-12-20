
-- LSP
vim.opt.completeopt = { "menu", "menuone", "noselect" }

vim.keymap.set("i", "<C-Space>", function()
    vim.lsp.completion.get()
end, { desc = "LSP completion" })

vim.lsp.enable({ "lua_ls", "tsgo", "gopls", "rust_analyzer", "clangd" })

vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        local bufnr = ev.buf

        local opts = { buffer = bufnr, silent = true }
        local map = vim.keymap.set

        -- Navigation
        map("n", "gd", vim.lsp.buf.definition, opts)
        map("n", "gD", vim.lsp.buf.declaration, opts)
        map("n", "gr", vim.lsp.buf.references, opts)
        map("n", "gi", vim.lsp.buf.implementation, opts)
        map("n", "K", vim.lsp.buf.hover, opts)

        -- Refactoring
        map("n", "<leader>rn", vim.lsp.buf.rename, opts)
        map("n", "<leader>ca", vim.lsp.buf.code_action, opts)

        -- Formatting
        map("n", "<leader>f", function()
            vim.lsp.buf.format({ async = true })
        end, opts)

        -- Diagnostics
        map("n", "[d", vim.diagnostic.goto_prev, opts)
        map("n", "]d", vim.diagnostic.goto_next, opts)
        map("n", "<leader>d", vim.diagnostic.open_float, opts)

        -- Completion
				if client and client:supports_method("textDocument/completion") then
						vim.lsp.completion.enable(true, client.id, bufnr, {
								autotrigger = true,
						})
				end
    end,
})


