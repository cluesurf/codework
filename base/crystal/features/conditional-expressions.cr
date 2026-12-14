def classify(temp : Int32) : String
  tier = if temp >= 30
           "hot"
         elsif temp >= 15
           "mild"
         else
           "cold"
         end
  tier
end

puts classify(32)
puts classify(20)
puts classify(5)
