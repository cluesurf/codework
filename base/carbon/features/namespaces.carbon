library "namespaces";
import Cpp library "<string>";

namespace Csv {
  fn Format(first: Cpp.std.string, second: Cpp.std.string) -> Cpp.std.string {
    return first + "," + second;
  }
}

namespace Tsv {
  fn Format(first: Cpp.std.string, second: Cpp.std.string) -> Cpp.std.string {
    return first + "\t" + second;
  }
}

fn FormatBoth() -> (Cpp.std.string, Cpp.std.string) {
  let a: Cpp.std.string = Cpp.std.string("a");
  let b: Cpp.std.string = Cpp.std.string("b");
  return (Csv.Format(a, b), Tsv.Format(a, b));
}
