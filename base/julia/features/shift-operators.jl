left_shifted = 3 << 2
arithmetic_right = -16 >> 2
logical_right = Int32(-16) >>> 2

println("3 << 2 -> ", left_shifted)
println("-16 >> 2 -> ", arithmetic_right)
println("Int32(-16) >>> 2 -> ", logical_right)
