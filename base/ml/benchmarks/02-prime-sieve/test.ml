(* Harness for ML prime sieve *)
fun main () =
  let
    fun parseArgs ([], pos, iters) = (rev pos, iters)
      | parseArgs ("--iterations" :: v :: rest, pos, iters) =
          let
            val next = case Int.fromString v of SOME n => if n > 0 then n else iters | NONE => iters
          in
            parseArgs (rest, pos, next)
          end
      | parseArgs (x :: rest, pos, iters) = parseArgs (rest, x :: pos, iters)

    fun runLoop (0, _, last) = last
      | runLoop (n, limit, _) = runLoop (n - 1, limit, Code.sievePrimes limit)

    val (positional, iterations) = parseArgs (CommandLine.arguments (), [], 1)
    val limit =
      case positional of
        s :: _ => (case Int.fromString s of SOME n => n | NONE => 1000000)
      | [] => 1000000
    val (count, lastPrime, total) = runLoop (iterations, limit, (0, 0, 0))
  in
    print (LargeInt.toString count ^ " " ^ LargeInt.toString lastPrime ^ " " ^ LargeInt.toString total ^ "\n")
  end
