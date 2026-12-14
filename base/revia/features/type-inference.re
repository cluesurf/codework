re 0.1 compact
unit @inference_demo

fn @sum_doubled() -> int {
  %nums = [1, 2, 3]
  %total = 0
  for %n in %nums {
    %doubled = %n * 2
    %total = %total + %doubled
  }
  return %total
}
