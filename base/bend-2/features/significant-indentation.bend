def classify_sign(n: I64) -> String:
  if n > 0:
    "positive"
  else:
    if n == 0:
      "zero"
    else:
      "negative"

def main() -> String & String & String:
  (classify_sign(5), classify_sign(0), classify_sign(-2))
