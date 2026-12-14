def first_even(numbers)
  numbers.each do |number|
    return number if number.even?
  end
  -1
end

puts first_even([1, 3, 8, 10])
puts first_even([1, 3, 5])
