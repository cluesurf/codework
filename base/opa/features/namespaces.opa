module Csv {
  function string format(list(string) items) {
    String.concat(",", items)
  }
}

module Tsv {
  function string format(list(string) items) {
    String.concat("\t", items)
  }
}

function void main() {
  values = ["a", "b"];
  println(Csv.format(values));
  println(Tsv.format(values));
}

main();
