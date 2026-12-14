local function filter(source, predicate)
  return function()
    for value in source do
      if predicate(value) then return value end
    end
  end
end

local function map(source, transform)
  return function()
    local value = source()
    if value ~= nil then return transform(value) end
  end
end

local function odd_square_sum(numbers)
  local index = 0
  local function source() index = index + 1 return numbers[index] end
  local odds = filter(source, function(n) return n % 2 == 1 end)
  local squares = map(odds, function(n) return n * n end)
  local total = 0
  for value in squares do total = total + value end
  return total
end

print(odd_square_sum({ 1, 2, 3, 4, 5 }))
