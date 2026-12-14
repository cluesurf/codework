library "conditional_conformance";

class Box(T:! type) {
  var value: T;
}

impl forall [T:! Core.EqWith(T)] Box(T) as Core.EqWith(Box(T)) {
  fn Equal[self: Self](other: Self) -> bool {
    return self.value == other.value;
  }
}

class Opaque {}

fn VerifyConditionalConformance() -> (bool, bool) {
  let first: Box(i32) = {.value = 5};
  let second: Box(i32) = {.value = 5};
  let third: Box(i32) = {.value = 6};
  // Comparing Box(Opaque) values fails at compile time because Opaque is not EqWith.
  return (first == second, first == third);
}
