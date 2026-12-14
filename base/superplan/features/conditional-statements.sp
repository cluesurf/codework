; Conditional branch selecting exactly one sign label for n
Unterprogramm record_sign(n, log, k):
  Wenn n > 0:
    "pos" = log[k]
  Sonst:
    Wenn n = 0:
      "zero" = log[k]
    Sonst:
      "neg" = log[k]
    Ende
  Ende
Ende record_sign
