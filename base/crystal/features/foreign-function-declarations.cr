lib LibStandardC
  fun c_abs = abs(value : Int32) : Int32
end

puts LibStandardC.c_abs(-42)
puts LibStandardC.c_abs(17)
