def classify_sign(n : Int32) : String
  if n > 0
    "positive"
  elsif n < 0
    "negative"
  else
    "zero"
  end
end

puts classify_sign(5)
puts classify_sign(-2)
puts classify_sign(0)
