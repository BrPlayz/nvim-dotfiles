return {
	{
		"saghen/blink.compat",
		version = "2.*",
		lazy = true,
		opts = {},
	},
	{
		"saghen/blink.cmp",
		branch = "v1", -- Stable Branch
		build = "cargo build --release", -- Build from Source: Should fix Rust-based Fuzzy matching
		dependencies = {
			"L3MON4D3/LuaSnip",
		},
		---@module "blink.cmp"
		---@type blink.cmp.Config
		config = function()
			local blink = require("blink.cmp")
			blink.setup({
				completion = {
					ghost_text = {
						enabled = true,
						show_with_menu = true,
					},
					menu = {
						auto_show = true,
					},
				},
				fuzzy = {
					implementation = "prefer_rust_with_warning",
				},

				-- Todo: Add custom keybinds
				keymap = {
					preset = "default",

					["<CR>"] = { "accept", "fallback" } -- Enter: Accept Item
				},
				snippets = { preset = "luasnip" },
				sources = {
					default = { "lsp", "buffer", "snippets", "omni" },
				},
			})
		end,
	},
}
