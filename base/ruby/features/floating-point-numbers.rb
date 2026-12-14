def circle_area(radius)
  3.141592653589793 * radius * radius
end

infinity = 1.0 / 0.0
not_a_number = 0.0 / 0.0

puts circle_area(2.5)
puts infinity
puts not_a_number.nan?
puts not_a_number != not_a_number
