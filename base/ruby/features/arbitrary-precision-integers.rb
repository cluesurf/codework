def factorial(limit)
  (1..limit).reduce(1, :*)
end

puts 2**100
puts factorial(30)
