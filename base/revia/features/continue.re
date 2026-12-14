re 0.1 compact
unit @skip_negatives

fn @sum_positive() -> int {
  %items = [3, -1, 4, -2, 5]
  mut %total = 0
  for %item in %items {
    if %item < 0 {
      continue
    }
    %total = %total + %item
  }
  return %total
}
