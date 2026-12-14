module Csv {
  bindingset[x]
  string format(string x) { result = x + "," }
}

module Tsv {
  bindingset[x]
  string format(string x) { result = x + "\t" }
}

select Csv::format("a"), Tsv::format("a")
