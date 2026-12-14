local function block_scope_demo()
  local total = 10
  local inner_total
  do
    local total = 25
    inner_total = total
  end
  return inner_total, total
end

local inner_value, outer_value = block_scope_demo()
print(inner_value, outer_value)
