def classify_score(score: Int) -> String
  case score
  when 100
    "perfect"
  when 80..99
    "strong"
  when 60..79
    "passing"
  else
    "retry"
  end
end

def main() -> Void
  puts(classify_score(100))
  puts(classify_score(88))
  puts(classify_score(65))
  puts(classify_score(42))
end
