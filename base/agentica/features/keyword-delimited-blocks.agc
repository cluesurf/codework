def classify_sign(n: Int) -> String
  if n > 0
    "positive"
  else
    if n < 0
      "negative"
    else
      "zero"
    end
  end
end

def main() -> Void
  puts(classify_sign(5))
  puts(classify_sign(-2))
  puts(classify_sign(0))
end
