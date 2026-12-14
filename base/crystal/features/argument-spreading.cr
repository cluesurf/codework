def sum_three(first : Int32, second : Int32, third : Int32) : Int32
  first + second + third
end

numbers = {4, 5, 6}
puts sum_three(*numbers)
puts sum_three(*{10, -3, 2})
