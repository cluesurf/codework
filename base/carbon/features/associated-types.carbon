library "associated_types";

interface Container {
  let Item:! type;
  fn Get[self: Self]() -> Item;
}

class IntBox {
  var value: i32;

  impl as Container where .Item = i32 {
    fn Get[self: Self]() -> i32 {
      return self.value;
    }
  }
}

fn ReadBox() -> i32 {
  let box: IntBox = {.value = 42};
  return box.Get();
}
