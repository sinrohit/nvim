vim.lsp.config("nil_ls", {
	settings = {
		["nil"] = {
			nix = {
				flake = {
					nixpkgsInputName = vim.NIL,
				},
			},
		},
	},
})

vim.lsp.enable("nil_ls")
vim.treesitter.start()
