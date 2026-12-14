type Percentage = range[0..100]

proc scaleScore(p: Percentage): int =
  int(p)

echo scaleScore(75)
# scaleScore(120) fails range checking at compile time or runtime.
