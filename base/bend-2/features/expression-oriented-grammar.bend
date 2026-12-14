def parity(n: I64) -> String:
  label = if (n % 2) == 0:
    "even"
  else:
    "odd"
  label

def main() -> String & String:
  (parity(4), parity(7))
