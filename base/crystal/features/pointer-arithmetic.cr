values = [10, 20, 30, 40]
ptr = values.to_unsafe

third = (ptr + 2).value
distance = (ptr + 3) - ptr

puts third
puts distance
