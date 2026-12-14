def find_negative(numbers)
  numbers.each do |number|
    return number if number < 0
  end
  0
end

puts find_negative([4, -3, 9])
puts find_negative([4, 2, 9])
