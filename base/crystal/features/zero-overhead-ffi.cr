@[Link("m")]
lib LibNativeMath
  fun c_hypot = hypot(x : Float64, y : Float64) : Float64
end

puts LibNativeMath.c_hypot(3.0, 4.0)
puts LibNativeMath.c_hypot(5.0, 12.0)
