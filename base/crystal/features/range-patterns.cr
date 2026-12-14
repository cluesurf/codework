def grade(score : Int32) : String
  case score
  when 90..100 then "A"
  when 80..89  then "B"
  when 0..79   then "C"
  else              "invalid"
  end
end

puts grade(95)
puts grade(80)
puts grade(65)
