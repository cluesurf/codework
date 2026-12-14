def make_adder(offset)
  ->(value) { value + offset }
end

add_seven = make_adder(7)
add_ten = make_adder(10)

puts add_seven.call(5)
puts add_ten.call(5)
