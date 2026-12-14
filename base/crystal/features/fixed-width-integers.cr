small : Int8 = 127_i8
port : UInt16 = 65535_u16
counter : Int64 = 1_000_000_000_000_i64

puts "Int8: #{small} (#{sizeof(Int8)} byte)"
puts "UInt16: #{port} (#{sizeof(UInt16)} bytes)"
puts "Int64: #{counter} (#{sizeof(Int64)} bytes)"
