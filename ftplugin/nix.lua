vim.lsp.config("nil_ls", {
	settings = {
		["nil"] = {
			nix = {
				flake = {
					nixpkgsInputName = vim.NIL,
					-- Don't prompt to fetch missing flake inputs on attach
					autoArchive = false,
				},
			},
		},
	},
})

vim.lsp.enable("nil_ls")
vim.treesitter.start()
