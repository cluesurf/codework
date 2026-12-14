def sum_to(n: U64, acc: U64) -> U64:
  match n:
    case 0:
      acc
    case k:
      sum_to(k - 1, acc + k)

def main() -> U64:
  sum_to(100000, 0)
