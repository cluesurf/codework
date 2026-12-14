is_ready = true
has_error = false

puts is_ready && !has_error
puts !is_ready || has_error
puts false || (3 > 5)
puts true.is_a?(TrueClass)
puts false.is_a?(FalseClass)
