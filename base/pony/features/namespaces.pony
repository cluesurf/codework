primitive Csv
  fun format(fields: Array[Stringable] box): String =>
    ",".join(fields.values())

primitive Tsv
  fun format(fields: Array[Stringable] box): String =>
    "\t".join(fields.values())

actor Main
  new create(env: Env) =>
    let row = [as Stringable: "a"; "b"]
    env.out.print(Csv.format(row)) // a,b
    env.out.print(Tsv.format(row)) // a	b
