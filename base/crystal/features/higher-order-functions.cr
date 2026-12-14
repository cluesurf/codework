def apply_twice(fn : Int32 -> Int32, value : Int32) : Int32
  fn.call(fn.call(value))
end

puts apply_twice(->(x : Int32) { x + 3 }, 4)
puts apply_twice(->(x : Int32) { x * 2 }, 3)
