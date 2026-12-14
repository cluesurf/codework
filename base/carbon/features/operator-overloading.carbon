library "operator_overloading";

class Vec2 {
  var x: i32;
  var y: i32;

  impl as Core.AddWith(Self) where .Result = Self {
    fn Op[self: Self](other: Self) -> Self {
      return {.x = self.x + other.x, .y = self.y + other.y};
    }
  }
}

fn AddVectors() -> Vec2 {
  let left: Vec2 = {.x = 1, .y = 2};
  let right: Vec2 = {.x = 3, .y = 4};
  return left + right;
}
