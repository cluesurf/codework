local bit = require("bit")
local dir = (arg[0] or ""):match("^(.*[/\\])") or ""
local code = dofile(dir .. "code.lua")

local requested = tonumber(arg[1]) or 14
local min_depth = 4
local effective_max = requested < (min_depth + 2) and (min_depth + 2) or requested
local stretch_depth = effective_max + 1

print(string.format("stretch tree of depth %d\t check: %d", stretch_depth, code.check_tree(code.make_tree(stretch_depth))))

local long_lived = code.make_tree(effective_max)

for depth = min_depth, effective_max, 2 do
  local iterations = bit.lshift(1, effective_max - depth + min_depth)
  local total = code.check_depth(depth, iterations)
  print(string.format("%d\t trees of depth %d\t check: %d", iterations, depth, total))
end

print(string.format("long lived tree of depth %d\t check: %d", effective_max, code.check_tree(long_lived)))
