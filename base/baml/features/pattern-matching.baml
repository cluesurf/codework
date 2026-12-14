function classifyScore(score: int) -> string {
  match (score) {
    100 => "perfect",
    s if s >= 80 && s <= 99 => "strong",
    s if s >= 60 && s <= 79 => "passing",
    _ => "retry",
  }
}

function main() -> void {
  log.info(classifyScore(100));
  log.info(classifyScore(88));
  log.info(classifyScore(65));
  log.info(classifyScore(42));
}
