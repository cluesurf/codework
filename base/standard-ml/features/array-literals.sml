val primes = Array.fromList [2, 3, 5, 7, 11]

fun inspectPrimes () =
  let
    val count = Array.length primes
  in
    (count, Array.sub (primes, 0), Array.sub (primes, count - 1))
  end

val (count, first, last) = inspectPrimes ()

val () =
  print (
    Int.toString count ^ ", " ^
    Int.toString first ^ ", " ^
    Int.toString last ^ "\n"
  )
