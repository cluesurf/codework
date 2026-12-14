(* Harness for ML expression evaluator *)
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
      | runLoop (n, content, _) = runLoop (n - 1, content, Code.evaluateLines content)

    val (positional, iterations) = parseArgs (CommandLine.arguments (), [], 1)
    val stream = TextIO.openIn (hd positional)
    val content = TextIO.inputAll stream
    val () = TextIO.closeIn stream
    val lines = runLoop (iterations, content, [])
  in
    app (fn line => print (line ^ "\n")) lines
  end
