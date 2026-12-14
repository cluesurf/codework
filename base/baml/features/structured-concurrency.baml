function scopedSum() -> int {
  let first = spawn { 2 * 21 };
  let second = spawn { 1 + 1 };
  let results = await baml.future.all([first, second]);
  results[0] + results[1]
}

function main() -> void {
  log.info(scopedSum());
}
