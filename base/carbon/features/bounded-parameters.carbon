library "bounded_parameters";
import Cpp library "<string>";

interface Ordered {
  fn LessThan[self: Self](other: Self) -> bool;
}

impl i32 as Ordered {
  fn LessThan[self: Self](other: Self) -> bool { return self < other; }
}

impl Cpp.std.string as Ordered {
  fn LessThan[self: Self](other: Self) -> bool { return self < other; }
}

fn Largest[T:! Ordered](first: T, second: T) -> T {
  return if first.LessThan(second) then second else first;
}

class Token {}

fn VerifyBounded() -> (i32, Cpp.std.string) {
  // Largest(Token{}, Token{}) fails at compile time because Token is not Ordered.
  return (Largest(7, 12), Largest(Cpp.std.string("apple"), Cpp.std.string("pear")));
}
