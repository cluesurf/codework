local function first_even(numbers)
  for _, value in ipairs(numbers) do
    if value % 2 == 0 then
      return value
    end
  end
  return -1
end

print(first_even({ 1, 3, 8, 10 }))
print(first_even({ 1, 3, 5 }))
