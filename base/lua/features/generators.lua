local function fibonacci()
  return coroutine.wrap(function()
    local current, next_value = 0, 1
    while true do
      coroutine.yield(current)
      current, next_value = next_value, current + next_value
    end
  end)
end

local function take(count, generator)
  local results = {}
  for index = 1, count do
    results[index] = generator()
  end
  return results
end

print(table.concat(take(6, fibonacci()), ", "))
