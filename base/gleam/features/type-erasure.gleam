pub type Box(a) {
  Box(value: a)
}

type RuntimeTag

@external(erlang, "erlang", "element")
fn tuple_tag(index: Int, value: Box(a)) -> RuntimeTag

pub fn same_runtime_box() -> Bool {
  let int_box: Box(Int) = Box(1)
  let string_box: Box(String) = Box("a")
  // Generic parameters are erased at compile time; both share the runtime `box` tag.
  tuple_tag(1, int_box) == tuple_tag(1, string_box)
}
