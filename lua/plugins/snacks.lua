return {
	{
		"folke/snacks.nvim",
		lazy = false,
		priority = 1000,
		---@type snacks.Config
		opts = {
			---@class snacks.animate.Config
			---@field easing? snacks.animate.easing|snacks.animate.easing.Fn
			animate = {
				enabled = true,
				---@type snacks.animate.Duration|number
				duration = 25, -- 1ms/step
				easing = "linear",
				fps = 120,
			},
		},
	},
}
