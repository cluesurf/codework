library "selective_imports";

namespace Stats {
  fn Min(left: i32, right: i32) -> i32 {
    return if left < right then left else right;
  }

  fn Max(left: i32, right: i32) -> i32 {
    return if left > right then left else right;
  }

  fn Abs(value: i32) -> i32 {
    return if value < 0 then -value else value;
  }
}

// Selectively alias only Min and Max into local scope, omitting Abs.
alias Min = Stats.Min;
alias Max = Stats.Max;

fn UseSelected() -> (i32, i32) {
  // Calling `Abs(-3)` unqualified is an unbound-name compile error.
  return (Min(3, 7), Max(3, 7));
}
