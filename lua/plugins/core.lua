return {
	{ -- Mason: LSP Package Manager
		"mason-org/mason.nvim",
		lazy = false,
		opts = {},
	},
	{ -- Treesitter
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate"
	},

}
