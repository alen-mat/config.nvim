local colors = {
  bg = { rgb = "#000000" },
  fg = { rgb = "#e6e9ef" },

  black = { rgb = "#0b0e12" },
  red = { rgb = "#ff6b6b" },
  green = { rgb = "#7ee787" },
  yellow = { rgb = "#ffd166" },
  blue = { rgb = "#6cb6ff" },
  magenta = { rgb = "#d2a8ff" },
  cyan = { rgb = "#56d4dd" },
  white = { rgb = "#ffffff" },

  gray = { rgb = "#8b949e" },
  dim = { rgb = "#4b5563" },
  border = { rgb = "#2b333d" },
  surface1 = { rgb = "#0b0e12" },
  surface2 = { rgb = "#12161c" },
  surface3 = { rgb = "#1a2028" },
  cursorline = { rgb = "#10141a" },
  colorcolumn = { rgb = "#181c22" },
  visual = { rgb = "#1d3557" },
  menu = { rgb = "#0b0e12" },
  menu_sel = { rgb = "#1c2b3a" },
  status = { rgb = "#12161c" },
  tabline = { rgb = "#0b0e12" },
  search_bg = { rgb = "#5c4700" },
  search_fg = { rgb = "#ffe58f" },
  match_bg = { rgb = "#1f3d5c" },
  add_bg = { rgb = "#0d2b1a" },
  change_bg = { rgb = "#2b2100" },
  delete_bg = { rgb = "#3a1216" },
}

local function rgb_to_xterm(hex)
  local r = tonumber(hex:sub(2, 3), 16)
  local g = tonumber(hex:sub(4, 5), 16)
  local b = tonumber(hex:sub(6, 7), 16)

  local function level(v)
    return math.floor((v / 255) * 5 + 0.5)
  end

  return 16 + 36 * level(r) + 6 * level(g) + level(b)
end

for _, color in pairs(colors) do
  color.tci = rgb_to_xterm(color.rgb)
end

return colors
-- vim: ts=2 sts=2 sw=2 et
