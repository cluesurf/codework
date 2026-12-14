; Infix binary operators and divisibility test between 3 and 12
Unterprogramm divides(a, b):
  b - (b / a) * a = rest
  Wenn rest = 0:
    1 = ergebnis
  Sonst:
    0 = ergebnis
  Ende
Ende divides
