library "lexical_scope";

let base_value: i32 = 10;

fn AddBase(value: i32) -> i32 {
  return value + base_value;
}

fn CallerScope() -> i32 {
  let base_value: i32 = 100;
  return AddBase(5);
}
