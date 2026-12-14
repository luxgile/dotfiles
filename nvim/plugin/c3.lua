vim.pack.add({ "https://github.com/ManuLinares/nvim-c3" })

require("c3").setup()

-- To fix formating
vim.api.nvim_create_autocmd("FileType", {
	pattern = "c3",
	callback = function(event)
		local format = function()
			require("conform").format({
				bufnr = event.buf,
				lsp_format = "never",
			})
		end

		for _, command in ipairs({ "C3Format", "Format" }) do
			vim.api.nvim_buf_create_user_command(event.buf, command, format, {
				force = true,
				desc = "Format C3 with c3fmt",
			})
		end
	end,
})
