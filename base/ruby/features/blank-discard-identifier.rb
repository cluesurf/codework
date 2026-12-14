def second_value(pair)
  _, value = pair
  value
end

puts second_value([10, 42])
puts second_value(["skip", "keep"])
