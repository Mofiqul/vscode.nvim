-- Prints every palette key with its value, one per line, as `key = #RRGGBB`.
--
-- Users refer to these keys in `color_overrides` and `group_overrides`, so they must stay stable:
-- tests/run.sh compares this output with tests/snapshots/palette.txt and reports keys that changed
-- value or disappeared.

-- `--clean` means no user config, so `get_colors()` returns the palette without overrides.
local palette = require("vscode.colors").get_colors()

local keys = {}
for key, _ in pairs(palette) do
    table.insert(keys, key)
end

-- Sort by theme, then family, then numeric rank, so `d_gray_2000` comes before `d_gray_10000`.
local function parts(key)
    local theme, family, rank = key:match("^(%a)_(%a+)_(%d+)$")
    assert(theme, "palette key does not follow <theme>_<family>_<rank>: " .. key)
    return theme, family, tonumber(rank)
end

table.sort(keys, function(a, b)
    local theme_a, family_a, rank_a = parts(a)
    local theme_b, family_b, rank_b = parts(b)
    if theme_a ~= theme_b then
        return theme_a < theme_b
    end
    if family_a ~= family_b then
        return family_a < family_b
    end
    return rank_a < rank_b
end)

for _, key in ipairs(keys) do
    io.write(string.format("%s = %s\n", key, palette[key]:upper()))
end
