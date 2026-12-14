is_ready = true
has_error = false

puts is_ready && !has_error
puts !is_ready || has_error
puts false || (3 > 5)
puts typeof(true) == Bool
