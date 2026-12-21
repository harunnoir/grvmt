local M = {}

local function hex2rgb(hex)
  hex = hex:gsub("#", "")
  return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
end

--- Mix `fg` over `bg`. alpha is the share of `fg` (0..1).
function M.blend(fg, bg, alpha)
  local fr, fg_, fb = hex2rgb(fg)
  local br, bg_, bb = hex2rgb(bg)
  local function ch(a, b)
    return math.floor(a * alpha + b * (1 - alpha) + 0.5)
  end
  return string.format("#%02x%02x%02x", ch(fr, br), ch(fg_, bg_), ch(fb, bb))
end

--- Apply a table of highlight groups. A string value is treated as a link.
function M.apply(groups)
  for name, spec in pairs(groups) do
    if type(spec) == "string" then
      spec = { link = spec }
    end
    vim.api.nvim_set_hl(0, name, spec)
  end
end

return M
