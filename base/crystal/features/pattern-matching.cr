def classify_score(score : Int32) : String
  case score
  when 100    then "perfect"
  when 80..99 then "strong"
  when 60..79 then "passing"
  else             "retry"
  end
end

[100, 88, 65, 42].each do |score|
  puts "#{score} -> #{classify_score(score)}"
end
