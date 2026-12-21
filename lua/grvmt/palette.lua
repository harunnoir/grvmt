local M = {}

-- Gruvbox Material (dark) values.
local base = {
  fg = "#d4be98",
  grey0 = "#7c6f64",
  grey1 = "#928374",
  grey2 = "#a89984",
  red = "#ea6962",
  orange = "#e78a4e",
  yellow = "#d8a657",
  green = "#a9b665",
  aqua = "#89b482",
  blue = "#7daea3",
  purple = "#d3869b",
  bg_red = "#442e2d",
  bg_green = "#333e34",
  bg_blue = "#0e363e",
  bg_yellow = "#473c29",
}

local contrast = {
  hard = {
    bg_dim = "#141617", bg0 = "#1d2021", bg1 = "#282828", bg2 = "#282828",
    bg3 = "#3c3836", bg4 = "#3c3836", bg5 = "#504945",
  },
  medium = {
    bg_dim = "#1b1b1b", bg0 = "#282828", bg1 = "#32302f", bg2 = "#32302f",
    bg3 = "#45403d", bg4 = "#45403d", bg5 = "#5a524c",
  },
  soft = {
    bg_dim = "#252423", bg0 = "#32302f", bg1 = "#3c3836", bg2 = "#3c3836",
    bg3 = "#504945", bg4 = "#504945", bg5 = "#665c54",
  },
}

function M.get(opts)
  local c = vim.tbl_extend("force", base, contrast[opts.contrast] or contrast.hard)
  if opts.on_colors then
    opts.on_colors(c)
  end
  return c
end

return M
