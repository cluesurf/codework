re 0.1 compact
unit @halving

fn @halvings(%n: int) -> int {
  mut %current = %n
  mut %steps = 0
  loop while %current > 1 {
    %current = %current / 2
    %steps = %steps + 1
  }
  return %steps
}

fn @demo() -> (int, int) {
  return (@halvings(1), @halvings(16))
}
