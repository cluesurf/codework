re 0.1 compact
unit @scopes

fn @shadow_demo() -> (int, int) {
  %total = 10
  %inner_total = {
    %total = 25
    %total
  }
  return (%inner_total, %total)
}
