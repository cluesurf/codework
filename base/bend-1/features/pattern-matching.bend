def classify_score(score):
  if score == 100:
    return "perfect"
  elif score >= 80:
    return "strong"
  elif score >= 60:
    return "passing"
  else:
    return "retry"

def main:
  return (classify_score(100), classify_score(88), classify_score(65), classify_score(42))
