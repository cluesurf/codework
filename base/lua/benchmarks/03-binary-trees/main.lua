local bit = require("bit")

local function make_tree(depth)
  if depth == 0 then
    return {}
  end
  return { make_tree(depth - 1), make_tree(depth - 1) }
end

local function check_tree(node)
  if node[1] == nil then
    return 1
  end
  return 1 + check_tree(node[1]) + check_tree(node[2])
end

local requested = tonumber(arg[1]) or 14
local min_depth = 4
local effective_max = requested < (min_depth + 2) and (min_depth + 2) or requested
local stretch_depth = effective_max + 1

print(string.format("stretch tree of depth %d\t check: %d", stretch_depth, check_tree(make_tree(stretch_depth))))

local long_lived = make_tree(effective_max)

for depth = min_depth, effective_max, 2 do
  local iterations = bit.lshift(1, effective_max - depth + min_depth)
  local total = 0
  for _ = 1, iterations do
    total = total + check_tree(make_tree(depth))
  end
  print(string.format("%d\t trees of depth %d\t check: %d", iterations, depth, total))
end

print(string.format("long lived tree of depth %d\t check: %d", effective_max, check_tree(long_lived)))
