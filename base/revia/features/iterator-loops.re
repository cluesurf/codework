re 0.1 compact
unit @iter_demo

fn @total_word_length() -> int {
  %words = ["ant", "bear", "cat"]
  mut %total = 0
  for %word in %words {
    %total = %total + text.length(%word)
  }
  return %total
}
