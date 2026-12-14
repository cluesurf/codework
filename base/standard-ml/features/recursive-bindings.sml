fun runFactorial () =
  let
    val rec factorial = fn
      0 => 1
    | n => n * factorial (n - 1)
  in
    (factorial 5, factorial 0)
  end

val (fact5, fact0) = runFactorial ()

val () =
  print (Int.toString fact5 ^ ", " ^ Int.toString fact0 ^ "\n")
