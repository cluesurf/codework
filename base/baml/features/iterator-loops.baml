function total_chars(words: string[]) -> int {
  let total = 0;
  for (let word in words) {
    total += word.length();
  }
  total
}

function main() -> void {
  log.info(total_chars(["ant", "bear", "cat"]));
  log.info(total_chars([]));
}
