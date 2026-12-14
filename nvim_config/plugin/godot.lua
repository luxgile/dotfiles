vim.filetype.add({
	extension = {
		gd = "gdscript",
	},
})

vim.lsp.config("gdscript", {
	name = "gdscript",
	cmd = vim.lsp.rpc.connect("127.0.0.1", 6005),
	filetypes = { "gdscript" },
	root_markers = { "project.godot" },
})

vim.lsp.enable("gdscript")
