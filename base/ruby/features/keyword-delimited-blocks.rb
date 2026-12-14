def classify_sign(number)
  if number > 0
    "positive"
  elsif number < 0
    "negative"
  else
    "zero"
  end
end

puts classify_sign(5)
puts classify_sign(-2)
puts classify_sign(0)
