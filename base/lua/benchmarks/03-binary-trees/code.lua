local M = {}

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

local function check_depth(depth, iterations)
  local total = 0
  for _ = 1, iterations do
    total = total + check_tree(make_tree(depth))
  end
  return total
end

M.make_tree = make_tree
M.check_tree = check_tree
M.check_depth = check_depth

return M
