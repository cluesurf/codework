def sum_three(first, second, third)
  first + second + third
end

numbers = [4, 5, 6]
puts sum_three(*numbers)
puts sum_three(*[10, -3, 2])
