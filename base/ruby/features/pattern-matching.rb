def classify_score(score)
  case score
  in 100
    "perfect"
  in 80..99
    "strong"
  in 60..79
    "passing"
  else
    "retry"
  end
end

[100, 88, 65, 42].each do |score|
  puts "#{score} -> #{classify_score(score)}"
end
