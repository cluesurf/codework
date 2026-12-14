function sumSpawnedProducts() -> int {
  let left = spawn { 6 * 7 };
  let right = spawn { 3 * 5 };
  let values = await baml.future.all([left, right]);
  values[0] + values[1]
}

function main() -> void {
  log.info(sumSpawnedProducts());
}
