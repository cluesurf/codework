(* Harness for ML matrix multiplication *)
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
      | runLoop (n, data, _) = runLoop (n - 1, data, Code.multiplyMatrices data)

    val (positional, iterations) = parseArgs (CommandLine.arguments (), [], 1)
    val stream = TextIO.openIn (hd positional)
    val content = TextIO.inputAll stream
    val () = TextIO.closeIn stream
    val data = Code.parseMatrices content
    val lines = runLoop (iterations, data, [])
  in
    app (fn line => print (line ^ "\n")) lines
  end
