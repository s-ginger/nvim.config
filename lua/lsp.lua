vim.lsp.enable({ "lua_ls", "tsgo", "gopls", "rust_analyzer", "clangd", "uiua" })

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

		local function map(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
		end

		-- Navigation
		map("n", "gd", vim.lsp.buf.definition, "Go to definition")
		map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
		map("n", "gr", vim.lsp.buf.references, "References")
		map("n", "gi", vim.lsp.buf.implementation, "Implementation")
		map("n", "K", vim.lsp.buf.hover, "Hover")

		-- Refactoring
		map("n", "<leader>rn", vim.lsp.buf.rename, "Rename")
		map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")

		-- Formatting
		map("n", "<leader>lf", function()
			vim.lsp.buf.format({ async = true })
		end, "Format buffer")

		-- Diagnostics
		map("n", "[d", vim.diagnostic.goto_prev, "Previous diagnostic")
		map("n", "]d", vim.diagnostic.goto_next, "Next diagnostic")
		map("n", "<leader>d", vim.diagnostic.open_float, "Show diagnostic")

		-- Completion
		if client and client:supports_method("textDocument/completion") then
			-- autotrigger only fires on server triggerCharacters (mostly punctuation),
			-- so add letters to get suggestions while typing identifiers
			local provider = client.server_capabilities.completionProvider
			if provider then
				provider.triggerCharacters = provider.triggerCharacters or {}
				for ch in ("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_"):gmatch(".") do
					if not vim.tbl_contains(provider.triggerCharacters, ch) then
						table.insert(provider.triggerCharacters, ch)
					end
				end
			end
			vim.lsp.completion.enable(true, client.id, bufnr, { autotrigger = true })
			map("i", "<C-Space>", vim.lsp.completion.get, "LSP completion")
		end
	end,
})
