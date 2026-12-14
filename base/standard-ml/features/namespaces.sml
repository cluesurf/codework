structure Csv = struct
  fun format fields = String.concatWith "," fields
end

structure Tsv = struct
  fun format fields = String.concatWith "\t" fields
end

val () =
  print (
    Csv.format ["a", "b"] ^ "\n" ^
    Tsv.format ["a", "b"] ^ "\n"
  )
