|| Pattern matching combines literal patterns and guards across equations
classify_score :: num -> [char]
classify_score 100 = "perfect"
classify_score n
  = "strong",  if n >= 80 & n <= 99
  = "passing", if n >= 60 & n <= 79
  = "retry",   otherwise

labels :: [[char]]
labels = map classify_score [100, 88, 65, 42]
