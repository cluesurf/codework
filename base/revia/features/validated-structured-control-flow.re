re 0.1 compact
unit @structured_cfg

// Only properly nested if and loop regions pass canonical graph verification;
// irreducible jumps into a loop body are rejected before execution.
fn @count_positive(%nums: list<int>) -> int {
  %i = 0
  %hits = 0
  loop while %i < list.length(%nums) {
    if list.get(%nums, %i) > 0 {
      %hits = %hits + 1
    }
    %i = %i + 1
  }
  return %hits
}
