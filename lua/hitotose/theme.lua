local Util = require("hitotose.util")
local Colors = require("hitotose.colors")

local M = {}

---@class hitotose.Theme
---@field config hitotose.Config
---@field colors ColorScheme
---@field highlights hitotose.Highlights

---@param opts hitotose.Config
---@return hitotose.Theme
function M.setup(opts)
	local config = require("hitotose.config")
	opts = config.extend(opts)

	---@type hitotose.Theme
	local theme = {
		config = opts,
		colors = Colors.setup(opts),
		highlights = {},
	}

	theme.highlights = require("hitotose.highlights").get(theme)

	Util.on_highlights(theme.highlights, theme.colors, opts.on_highlights)

	Util.apply(theme)

	return theme
end

return M
