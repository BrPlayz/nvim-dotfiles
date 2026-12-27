-- Set Colorscheme
vim.cmd.colorscheme("everforest")

-- Setting LSP capabilities
local blink_capabilities = require("blink.cmp").get_lsp_capabilities()
vim.lsp.config("*", {
	capabilities = blink_capabilities
})


-- Extend <Esc>
vim.keymap.set({"n", "i"}, "<Esc>", function()
	vim.cmd("nohl")
	vim.cmd("stopinsert")
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		if vim.api.nvim_win_get_config(win).relative == "win" then
			vim.api.nvim_win_close(win, false)
		end
	end
end, { desc = "Exit to Normal Mode + Clear: Search Highlights, Messages, Floating Windows" })
