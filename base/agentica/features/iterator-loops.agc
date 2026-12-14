def total_length(words: List[String]) -> Int
  total = 0
  for word in words
    total = total + word.size
  end
  total
end

def main() -> Void
  puts(total_length(["ant", "bear", "cat"]))
end
