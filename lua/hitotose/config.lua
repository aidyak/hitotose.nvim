local M = {}

M.version = "0.1.0"

---@class hitotose.Config
---@field style? "spring"|"summer"|"autumn"|"winter"
---@field light_style? "spring"|"summer"|"autumn"|"winter"
---@field transparent? boolean
---@field terminal_colors? boolean
---@field on_colors? fun(colors: ColorScheme)
---@field on_highlights? fun(highlights: hitotose.Highlights, colors: ColorScheme)
M.defaults = {
	style = "spring",
	light_style = "summer",
	transparent = false,
	terminal_colors = true,
	on_colors = function(_) end,
	on_highlights = function(_, _) end,
}

---@type hitotose.Config
M.options = nil

---@param opts? hitotose.Config
function M.setup(opts)
	M.options = vim.tbl_deep_extend("force", {}, M.defaults, opts or {})
end

---@param opts? hitotose.Config
---@return hitotose.Config
function M.extend(opts)
	return vim.tbl_deep_extend("force", {}, M.options or M.defaults, opts or {})
end

return M
