library "type_inference";

fn SumDoubled() -> i32 {
  let numbers: array(i32, 3) = (1, 2, 3);
  var total: auto = 0;
  for (value: auto in numbers) {
    let doubled: auto = value * 2;
    total += doubled;
  }
  return total;
}
