namespace csv {
  fn format(x: String) -> String {
    return x + ",";
  }
}

namespace tsv {
  fn format(x: String) -> String {
    return x + "\t";
  }
}

fn main() {
  let a = csv::format("C4");
  let b = tsv::format("C4");
  print(a + b);
}
