interface Container {
  type Item
  function get(self) -> Item
}

class IntBox {
  value: int
}

implements Container for IntBox {
  type Item = int

  function get(self) -> int {
    self.value
  }
}

function main() -> void {
  let box = IntBox { value: 42 };
  log.info(box.get());
}
