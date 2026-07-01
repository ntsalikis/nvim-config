vim.wo.wrap = false

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.scrolloff = 8

vim.opt.cursorline = true

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2

vim.opt.autoindent = true

vim.g.mapleader = " "

vim.keymap.set("n", "<leader>n", vim.cmd.Ex)

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(event)
		local opts = { buffer = event.buf }

		local map = vim.keymap.set

		-- Information
		map("n", "K", vim.lsp.buf.hover, opts)
		map("n", "<C-k>", vim.lsp.buf.signature_help, opts)

		-- Navigation
		-- map("n", "gd", vim.lsp.buf.definition, opts)
		-- map("n", "gD", vim.lsp.buf.declaration, opts)
		-- map("n", "gi", vim.lsp.buf.implementation, opts)
		-- map("n", "gr", vim.lsp.buf.references, opts)
		-- map("n", "gt", vim.lsp.buf.type_definition, opts)

		-- Refactoring
		map("n", "<leader>rn", vim.lsp.buf.rename, opts)
		map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)

		-- Diagnostics
		map("n", "[d", vim.diagnostic.goto_prev, opts)
		map("n", "]d", vim.diagnostic.goto_next, opts)
		map("n", "<leader>e", vim.diagnostic.open_float, opts)
	end,
})
