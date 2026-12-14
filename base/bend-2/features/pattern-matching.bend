def classify_score(score: U64) -> String:
  match score:
    case 100:
      "perfect"
    case n:
      if n >= 80:
        "strong"
      else:
        if n >= 60:
          "passing"
        else:
          "retry"

def main() -> String & String & String & String:
  (classify_score(100), classify_score(88), classify_score(65), classify_score(42))
