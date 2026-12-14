; Blocks are delimited by explicit keywords (Unterprogramm/Wenn ... Ende)
Unterprogramm classifySign(n):
  Wenn n > 0:
    "positive" = label
  Sonst:
    Wenn n < 0:
      "negative" = label
    Sonst:
      "zero" = label
    Ende
  Ende
Ende classifySign
