local function sum_squares(start, finish)
  local total = 0
  for i = start, finish, 1 do
    total = total + i * i
  end
  return total
end

print(sum_squares(1, 5))
print(sum_squares(1, 3))
