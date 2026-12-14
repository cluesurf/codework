def classify(temperature)
  tier = if temperature >= 30
    "hot"
  elsif temperature >= 15
    "mild"
  else
    "cold"
  end
  tier
end

puts classify(32)
puts classify(20)
puts classify(5)
