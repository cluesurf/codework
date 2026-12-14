function record_sign(n: int, entries: string[]) -> void {
  if (n > 0) {
    entries.push("pos");
  } else if (n == 0) {
    entries.push("zero");
  } else {
    entries.push("neg");
  }
}

function main() -> void {
  let entries: string[] = [];
  record_sign(4, entries);
  record_sign(0, entries);
  record_sign(-9, entries);
  log.info(entries);
}
