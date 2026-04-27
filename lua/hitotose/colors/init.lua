local Util = require("hitotose.util")

local M = {}

-- Base palette inspired by 和色 (traditional Japanese colors).
-- Per-season styles (spring/summer/autumn/winter) override bg/fg and accent
-- emphasis on top of this neutral foundation.
---@class Palette
M.default = {
	none = "NONE",
	bg_dark = "#16181d", -- 深墨 fukasumi
	bg = "#1d2027", -- 墨 sumi
	bg_highlight = "#292d36", -- 薄墨 usuzumi
	terminal_black = "#3c4049",
	fg = "#d8d4c8", -- 生成 kinari
	fg_dark = "#b8b4a8", -- 砂色 sunairo
	fg_gutter = "#4a4d56",
	dark3 = "#5a5e6a",
	comment = "#6c7080", -- 鈍色 nibi
	dark5 = "#818595",
	blue0 = "#2a4060", -- 褐色 kachi
	blue = "#5b87bf", -- 露草 tsuyukusa
	cyan = "#6ba8a8", -- 浅葱 asagi
	blue1 = "#4f7fa8", -- 空色 sorairo
	blue2 = "#3a5f8a", -- 縹 hanada
	blue5 = "#7fa8c4",
	blue6 = "#a4c4d4",
	blue7 = "#2a3548",
	magenta = "#9a6bbf", -- 桔梗 kikyou
	magenta2 = "#b04880", -- 蘇芳 suou
	purple = "#7a5ea8", -- 江戸紫 edomurasaki
	orange = "#d8895c", -- 黄丹 oudan
	yellow = "#d4a942", -- 山吹 yamabuki
	green = "#87a85a", -- 若苗 wakanae
	green1 = "#4d8a6a", -- 萌黄 moegi
	green2 = "#3a6b4a", -- 常磐 tokiwa
	teal = "#4a8585", -- 青磁 seiji
	red = "#c14b4b", -- 朱 ake
	red1 = "#a13a3a", -- 深緋 fukahi
	git = { change = "#5b87bf", add = "#4d8a6a", delete = "#a13a3a" },
	gitSigns = {
		add = "#3a6b4a",
		change = "#3a5f8a",
		delete = "#7a2a2a",
	},
}

---@param opts? hitotose.Config
---@return ColorScheme
function M.setup(opts)
	opts = opts or {}
	local config = require("hitotose.config")

	local style = opts.style or (config.options and config.options.style) or config.defaults.style
	local ok, palette = pcall(require, "hitotose.colors." .. style)
	if not ok then
		palette = {}
	end
	if type(palette) == "function" then
		palette = palette()
	end

	---@class ColorScheme: Palette
	local colors = vim.tbl_deep_extend("force", vim.deepcopy(M.default), palette)

	Util.bg = colors.bg
	Util.fg = colors.fg

	-- Popups and statusline
	colors.bg_popup = colors.bg_dark
	colors.bg_statusline = colors.bg_dark

	-- Sidebar and Floats
	colors.bg_sidebar = colors.bg_dark
	colors.bg_float = colors.bg_dark

	colors.bg_visual = Util.darken(colors.blue0, 0.4)
	colors.bg_search = colors.blue0
	colors.fg_sidebar = colors.fg_dark
	colors.fg_float = colors.fg

	colors.error = colors.red1
	colors.warning = colors.yellow
	colors.info = colors.blue2
	colors.hint = colors.teal

	colors.delta = {
		add = Util.darken(colors.green2, 0.45),
		delete = Util.darken(colors.red1, 0.45),
	}

	colors.diff = {
		add = Util.darken(colors.green2, 0.15),
		delete = Util.darken(colors.red1, 0.15),
		change = Util.darken(colors.blue7, 0.15),
		text = colors.blue7,
	}

	colors.git.ignore = colors.dark3
	colors.black = Util.darken(colors.bg, 0.8, "#000000")
	colors.border_highlight = Util.darken(colors.blue1, 0.8)
	colors.border = colors.black

	-- Terminal colors
	colors.terminal = {
		black = colors.black,
		black_bright = colors.terminal_black,
		red = colors.red,
		red_bright = colors.red,
		green = colors.green,
		green_bright = colors.green,
		yellow = colors.yellow,
		yellow_bright = colors.yellow,
		blue = colors.blue,
		blue_bright = colors.blue,
		magenta = colors.magenta,
		magenta_bright = colors.magenta,
		cyan = colors.cyan,
		cyan_bright = colors.cyan,
		white = colors.fg_dark,
		white_bright = colors.fg,
	}

	if config.options and config.options.on_colors then
		config.options.on_colors(colors)
	end
	if opts.on_colors then
		opts.on_colors(colors)
	end

	return colors
end

return M
