def add_pair(left : T, right : T) : T forall T
  left + right
end

int_sum = add_pair(4_i32, 7_i32)
float_sum = add_pair(1.5_f64, 3.0_f64)

puts "#{int_sum} (#{sizeof(typeof(int_sum))} bytes)"
puts "#{float_sum} (#{sizeof(typeof(float_sum))} bytes)"
