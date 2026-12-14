local function sum_pair(a, b)
  local left = a + 1
  local right = b + 1
  return left + right
end

-- Optional semicolons remain legal when separating statements explicitly
local first = sum_pair(3, 4); local second = sum_pair(0, 0);
print(first)
print(second)
