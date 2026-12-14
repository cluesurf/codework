re 0.1 compact
unit @first_class

fn @add_one(%x: int) -> int { return %x + 1 }
fn @square(%x: int) -> int { return %x * %x }

fn @apply_pipeline() -> int {
  %ops = [@add_one, @square]
  %value = 3
  for %op in %ops {
    %value = %op(%value)
  }
  return %value
}
