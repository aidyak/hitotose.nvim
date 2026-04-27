local M = {}

M.bg = "#000000"
M.fg = "#ffffff"

local uv = vim.uv or vim.loop

---@param c string
function M.rgb(c)
	c = tostring(c)
	return { tonumber(c:sub(2, 3), 16), tonumber(c:sub(4, 5), 16), tonumber(c:sub(6, 7), 16) }
end

---@param rgb number[]
function M.hex(rgb)
	return string.format("#%02x%02x%02x", rgb[1], rgb[2], rgb[3])
end

---@param foreground string foreground color
---@param background string background color
---@param alpha number|string number between 0 and 1. 0 results in bg, 1 results in fg
function M.blend(foreground, background, alpha)
	alpha = type(alpha) == "string" and (tonumber(alpha, 16) / 0xff) or alpha
	local bg = M.rgb(background)
	local fg = M.rgb(foreground)

	local blend_channel = function(i)
		local ret = (alpha * fg[i] + ((1 - alpha) * bg[i]))
		return math.floor(math.min(math.max(0, ret), 255) + 0.5)
	end

	return string.format("#%02x%02x%02x", blend_channel(1), blend_channel(2), blend_channel(3))
end

function M.darken(hex, amount, bg)
	return M.blend(hex, bg or M.bg, amount)
end

function M.lighten(hex, amount, fg)
	return M.blend(hex, fg or M.fg, amount)
end

---@param rgb number[]
local function rgb_to_hsl(rgb)
	local r, g, b = rgb[1] / 255, rgb[2] / 255, rgb[3] / 255
	local max, min = math.max(r, g, b), math.min(r, g, b)
	local h, s, l = 0, 0, (max + min) / 2
	if max ~= min then
		local d = max - min
		s = l > 0.5 and d / (2 - max - min) or d / (max + min)
		if max == r then
			h = (g - b) / d + (g < b and 6 or 0)
		elseif max == g then
			h = (b - r) / d + 2
		else
			h = (r - g) / d + 4
		end
		h = h / 6
	end
	return { h, s, l }
end

---@param hsl number[]
local function hsl_to_rgb(hsl)
	local h, s, l = hsl[1], hsl[2], hsl[3]
	local function hue(p, q, t)
		if t < 0 then t = t + 1 end
		if t > 1 then t = t - 1 end
		if t < 1 / 6 then return p + (q - p) * 6 * t end
		if t < 1 / 2 then return q end
		if t < 2 / 3 then return p + (q - p) * (2 / 3 - t) * 6 end
		return p
	end
	local r, g, b
	if s == 0 then
		r, g, b = l, l, l
	else
		local q = l < 0.5 and l * (1 + s) or l + s - l * s
		local p = 2 * l - q
		r = hue(p, q, h + 1 / 3)
		g = hue(p, q, h)
		b = hue(p, q, h - 1 / 3)
	end
	return { math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5), math.floor(b * 255 + 0.5) }
end

---@param color string hex color (#rrggbb)
function M.invert_color(color)
	if color and color ~= "NONE" then
		local hsl = rgb_to_hsl(M.rgb(color))
		hsl[3] = 1 - hsl[3]
		if hsl[3] < 0.4 then
			hsl[3] = hsl[3] + (1 - hsl[3]) * 0.3
		end
		return M.hex(hsl_to_rgb(hsl))
	end
	return color
end

---@param colors ColorScheme
---@param overrides table<string, string>|fun(colors: ColorScheme)
function M.on_colors(colors, overrides)
	if type(overrides) == "function" then
		overrides(colors)
	elseif type(overrides) == "table" then
		for k, v in pairs(overrides) do
			colors[k] = v
		end
	end
end

---@param highlights hitotose.Highlights
---@param colors ColorScheme
---@param overrides table<string, vim.api.keyset.highlight>|fun(highlights: hitotose.Highlights, colors: ColorScheme)
function M.on_highlights(highlights, colors, overrides)
	if type(overrides) == "function" then
		overrides(highlights, colors)
	elseif type(overrides) == "table" then
		for group, hl in pairs(overrides) do
			highlights[group] = vim.tbl_extend("force", highlights[group] or {}, hl)
		end
	end
end

---@param hl vim.api.keyset.highlight
function M.invert_highlight(hl)
	if hl.fg then
		hl.fg = M.invert_color(hl.fg)
	end
	if hl.bg then
		hl.bg = M.invert_color(hl.bg)
	end
	if hl.sp then
		hl.sp = M.invert_color(hl.sp)
	end
	return hl
end

---@param group string highlight group name
---@param hl vim.api.keyset.highlight
function M.highlight(group, hl)
	if hl.style then
		if type(hl.style) == "table" then
			hl = vim.tbl_extend("force", hl, hl.style)
		elseif hl.style:lower() ~= "none" then
			for s in string.gmatch(hl.style, "([^,]+)") do
				hl[s] = true
			end
		end
		hl.style = nil
	end
	vim.api.nvim_set_hl(0, group, hl)
end

---@param theme hitotose.Theme
function M.apply(theme)
	if vim.g.colors_name then
		vim.cmd("hi clear")
	end

	vim.o.termguicolors = true
	vim.g.colors_name = "hitotose-" .. theme.config.style

	for group, hl in pairs(theme.highlights) do
		M.highlight(group, hl)
	end

	if theme.config.terminal_colors then
		M.terminal(theme.colors)
	end
end

---@param colors ColorScheme
function M.terminal(colors)
	local t = colors.terminal or {}
	vim.g.terminal_color_0 = t.black or colors.black
	vim.g.terminal_color_1 = t.red or colors.red
	vim.g.terminal_color_2 = t.green or colors.green
	vim.g.terminal_color_3 = t.yellow or colors.yellow
	vim.g.terminal_color_4 = t.blue or colors.blue
	vim.g.terminal_color_5 = t.magenta or colors.magenta
	vim.g.terminal_color_6 = t.cyan or colors.cyan
	vim.g.terminal_color_7 = t.white or colors.fg_dark

	vim.g.terminal_color_8 = t.black_bright or colors.terminal_black
	vim.g.terminal_color_9 = t.red_bright or colors.red
	vim.g.terminal_color_10 = t.green_bright or colors.green
	vim.g.terminal_color_11 = t.yellow_bright or colors.yellow
	vim.g.terminal_color_12 = t.blue_bright or colors.blue
	vim.g.terminal_color_13 = t.magenta_bright or colors.magenta
	vim.g.terminal_color_14 = t.cyan_bright or colors.cyan
	vim.g.terminal_color_15 = t.white_bright or colors.fg
end

---@param path string
---@param data string
function M.write(path, data)
	local fd = uv.fs_open(path, "w", 420)
	if not fd then
		error("Failed to open file for writing: " .. path)
	end
	uv.fs_write(fd, data, 0)
	uv.fs_close(fd)
end

---@param path string
---@return string?
function M.read(path)
	local fd = uv.fs_open(path, "r", 438)
	if not fd then
		return nil
	end
	local stat = uv.fs_fstat(fd)
	if not stat then
		uv.fs_close(fd)
		return nil
	end
	local data = uv.fs_read(fd, stat.size, 0)
	uv.fs_close(fd)
	return data
end

return M
