[addOne(x:integer) : integer -> x + 1]
[square(x:integer) : integer -> x * x]

[applyPipeline(start:integer) : integer ->
  let ops := list(addOne, square),
      val := start in
    (for fn in ops val := funcall(fn, val),
     val)] // 3 -> 4 -> 16
