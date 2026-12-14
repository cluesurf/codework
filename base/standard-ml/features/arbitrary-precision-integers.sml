val twoTo100 : IntInf.int = IntInf.pow (2, 100)

fun factorial (n : IntInf.int) : IntInf.int =
  let
    fun loop (k, acc) =
      if k <= 1 then acc
      else loop (k - 1, acc * k)
  in
    loop (n, 1)
  end

val () =
  print (
    IntInf.toString twoTo100 ^ "\n" ^
    IntInf.toString (factorial 30) ^ "\n"
  )
