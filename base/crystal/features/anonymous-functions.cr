def make_adder(step : Int32) : Int32 -> Int32
  ->(x : Int32) { x + step }
end

add_five = make_adder(5)
puts add_five.call(7)
puts make_adder(10).call(3)
