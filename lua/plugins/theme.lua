-- Omarchy keeps the active theme in a state file and pointed this file at it
-- with a symlink. Read that state file at load time instead: it still follows
-- theme switches here, and on hosts without Omarchy (Windows) it simply falls
-- back to the default below, so this path is always a plain readable file.
local state = vim.fn.expand("~") .. "/.local/state/omarchy/current/theme/neovim.lua"

local ok, spec = pcall(dofile, state)
if ok and type(spec) == "table" then
	return spec
end

return {
	{
		"folke/tokyonight.nvim",
		priority = 1000,
	},
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "tokyonight-night",
		},
	},
}
