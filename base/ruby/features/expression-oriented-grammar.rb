def parity(number)
  label = if number.even?
    "even"
  else
    "odd"
  end
  label
end

puts parity(4)
puts parity(7)
