local base = 10

local function add_base(x)
  return x + base
end

local function call_with_local_base()
  local base = 100
  return add_base(5)
end

print(call_with_local_base())
