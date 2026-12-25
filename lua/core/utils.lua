-- BPLAYZ's Useful Utilities :3
--
--


-- =======================
-- ==      TABLES       ==
-- =======================


-- =======================
-- ==     FUNCTIONS     ==
-- =======================

-- Check Windows Installation
function checkMSWindows()
	return vim.fn.has("win32") -- Todo: make use of bools, instead of nums (1 = Windows, 0 = Other)
end
