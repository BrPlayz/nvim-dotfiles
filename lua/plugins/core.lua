return {
	{ -- Mason: nvim-lspconfig bridge
	    "mason-org/mason-lspconfig.nvim",
	    opts = {},
	    dependencies = {
	        "mason-org/mason.nvim",
	        "neovim/nvim-lspconfig",
	    },
	},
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
	{ -- LuaSnip: Snippet Engine
		"L3MON4D3/LuaSnip",
		lazy = true,
		dependencies = { "rafamadriz/friendly-snippets" },
	}
}
