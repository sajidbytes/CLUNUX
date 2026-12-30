-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "dark_horizon",

	-- hl_override = {
	-- 	Comment = { italic = true },
	-- 	["@comment"] = { italic = true },
	-- },
}

-- M.nvdash = { load_on_startup = true }

-- Update your M.ui block here:
M.ui = {
	statusline = {
		theme = "default",         -- Options: default, vscode, vscode_colored, minimalist
		separator_style = "arrow", -- Options: default, round, block, arrow
	},
}

return M

