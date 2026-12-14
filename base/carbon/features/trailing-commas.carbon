library "trailing_commas";
import Cpp library "<string>";

fn JoinTwo(
  first: Cpp.std.string,
  second: Cpp.std.string,
) -> Cpp.std.string {
  return first + "-" + second;
}

fn VerifyTrailingCommas() -> (i32, Cpp.std.string) {
  let colors: array(Cpp.std.string, 3) = (
    Cpp.std.string("red"),
    Cpp.std.string("green"),
    Cpp.std.string("blue"),
  );
  let joined: Cpp.std.string = JoinTwo(
    colors[0],
    colors[2],
  );
  return (3, joined);
}
