local function apply_twice(fn, value)
  return fn(fn(value))
end

local result = apply_twice(function(x) return x + 3 end, 4)
print(result)
