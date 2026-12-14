library "immutability_default";

fn BindingDemo() -> (i32, i32, i32) {
  let base_value: i32 = 10;
  let next_value: i32 = base_value + 5;
  var count: i32 = 0;
  count += 1;
  count += 1;
  return (base_value, next_value, count);
}
