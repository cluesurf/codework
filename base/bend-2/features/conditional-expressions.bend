def classify(temp: I64) -> String:
  tier = if temp >= 30:
    "hot"
  else:
    if temp >= 15:
      "mild"
    else:
      "cold"
  tier

def main() -> String & String & String:
  (classify(32), classify(20), classify(5))
