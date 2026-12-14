function updateScore() -> int {
  let score = 10;
  score = score + 15;
  score = 40;
  score
}

function main() -> void {
  log.info(updateScore());
}
