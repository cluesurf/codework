def checked_add(left : UInt8, right : UInt8) : UInt8?
  left + right
rescue OverflowError
  nil
end

puts checked_add(200_u8, 50_u8).inspect
puts checked_add(250_u8, 10_u8).inspect
