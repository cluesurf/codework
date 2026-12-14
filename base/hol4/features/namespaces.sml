structure Csv =
struct
  fun format (items : string list) : string =
    String.concatWith "," items
end

structure Tsv =
struct
  fun format (items : string list) : string =
    String.concatWith "\t" items
end

val csvRow = Csv.format ["a", "b"]
val tsvRow = Tsv.format ["a", "b"]
val checked = (csvRow = "a,b") andalso (tsvRow = "a\tb")
