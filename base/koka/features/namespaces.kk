pub fun csv/format(fields : list<string>) : string
  fields.join(",")

pub fun tsv/format(fields : list<string>) : string
  fields.join("\t")

pub fun main()
  val fields = ["a", "b"]
  println(csv/format(fields))
  println(tsv/format(fields))
