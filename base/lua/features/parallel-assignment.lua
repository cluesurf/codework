local function swap(a, b)
  a, b = b, a
  return a, b
end

local first, second = swap(1, 2)
print(first, second)
