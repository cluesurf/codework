def make_adder(step)
  ->(value) { value + step }
end

add_five = make_adder(5)
puts add_five.call(7)
