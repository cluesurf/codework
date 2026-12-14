local function add_one(x)
  return x + 1
end

local function square(x)
  return x * x
end

local function apply_all(operations, initial)
  local current = initial
  for _, operation in ipairs(operations) do
    current = operation(current)
  end
  return current
end

print(apply_all({ add_one, square }, 3))
