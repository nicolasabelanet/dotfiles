local on_attach = function(client, bufnr)
	if client.name == "ruff" then
		-- Disable hover in favor of Pyright
		client.server_capabilities.hoverProvider = false
	end
end

return {
	"neovim/nvim-lspconfig",
	opts = {
		inlay_hints = false,
		servers = {
			ruff = {
				on_attach = on_attach,
			},
			pyright = {
				settings = {
					pyright = {
						disableOrganizeImports = true, -- Using Ruff
					},
					python = {
						analysis = {
							ignore = { "*" }, -- Using Ruff
						},
					},
				},
			},

			htmx = {},
			tailwindcss = {},
		},
	},
}
