--!strict
local function firstEven(numbers: { number }): number
  for _, value in numbers do
    if value % 2 == 0 then
      return value
    end
  end
  return -1
end

assert(firstEven({ 1, 3, 8, 10 }) == 8)
assert(firstEven({ 1, 3, 5 }) == -1)
print(firstEven({ 1, 3, 8, 10 }), firstEven({ 1, 3, 5 }))
