vim.lsp.config("rust_analyzer", {
	on_attach = function()
		vim.keymap.set("n", "<leader>a", function()
			vim.cmd.RustLsp("codeAction") -- supports rust-analyzer's grouping
			-- or vim.lsp.buf.codeAction() if you don't want grouping.
		end, { silent = true, buffer = bufnr })
		vim.keymap.set(
			"n",
			"K", -- Override Neovim's built-in hover keymap with rustaceanvim's hover actions
			function()
				vim.cmd.RustLsp({ "hover", "actions" })
			end,
			{ silent = true, buffer = bufnr }
		)
	end,
})

vim.pack.add({ {
	src = "https://github.com/mrcjkb/rustaceanvim",
	version = vim.version.range("^9"),
} })
