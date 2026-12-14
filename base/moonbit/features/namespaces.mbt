struct Csv {}

struct Tsv {}

fn Csv::format(fields : Array[String]) -> String {
  fields.join(",")
}

fn Tsv::format(fields : Array[String]) -> String {
  fields.join("\t")
}

fn main {
  let row = ["a", "b"]
  println(Csv::format(row))
  println(Tsv::format(row))
}
