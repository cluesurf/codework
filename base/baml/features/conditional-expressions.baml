function classify(temp: int) -> string {
  let tier = if (temp >= 30) {
    "hot"
  } else if (temp >= 15) {
    "mild"
  } else {
    "cold"
  };
  tier
}

function main() -> void {
  log.info(classify(32));
  log.info(classify(20));
  log.info(classify(5));
}
