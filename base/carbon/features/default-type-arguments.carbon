library "default_type_arguments";

class Container(T:! type = String) {
  var value: T;
}

fn VerifyDefaults() -> (String, i32) {
  let default_box: Container() = {.value = "ready"};
  let integer_box: Container(i32) = {.value = 42};
  return (default_box.value, integer_box.value);
}
