library "type_classes";
import Cpp library "<string>";

interface Printable {
  fn Render[self: Self]() -> Cpp.std.string;
}

impl i32 as Printable {
  fn Render[self: Self]() -> Cpp.std.string {
    return Cpp.std.to_string(self);
  }
}

impl bool as Printable {
  fn Render[self: Self]() -> Cpp.std.string {
    return if self then Cpp.std.string("true") else Cpp.std.string("false");
  }
}

fn FormatPair[A:! Printable, B:! Printable](first: A, second: B) -> Cpp.std.string {
  return first.Render() + ", " + second.Render();
}

fn VerifyTypeClass() -> Cpp.std.string {
  return FormatPair(7, true);
}
