function summarize() -> int {
  let count = 42;
  let scores = [1.5, 2.5];
  count + scores.length()
}

function main() -> void {
  log.info(summarize());
}
