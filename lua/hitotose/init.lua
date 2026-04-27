local config = require("hitotose.config")

local M = {}
---@type (light?: string, dark?: string)
M.styles = {}

---@param opts? hitotose.Config
function M.load(opts)
  opts = require("hitotose.config").extend(opts)
  local bg = vim.o.background
  local style_bg = opts.style == "spring" and "light" or "dark"

  if bg ~= style_bg then
    if vim.g.colors_name == "hitotose-" .. opts.style then
      opts.style = bg == "light" and (M.styles.light or "spring") or (M.styles.dark or "summer")
    else
      vim.o.background = style_bg
    end
  end
  M.styles[vim.o.background] = opts.style
  return require("hitotose.theme").setup(opts)
end

M.setup = config.setup

return M
