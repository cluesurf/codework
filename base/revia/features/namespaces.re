re 0.1 compact
unit @formatters

namespace @csv {
  fn @format(%x: text.utf8) -> text.utf8 {
    return text.format("{},", %x)
  }
}

namespace @tsv {
  fn @format(%x: text.utf8) -> text.utf8 {
    return text.format("{}\t", %x)
  }
}

fn @main_demo() -> (text.utf8, text.utf8) {
  return (@csv.format("item"), @tsv.format("item"))
}
