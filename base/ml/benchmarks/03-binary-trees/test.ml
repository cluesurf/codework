(* Harness for ML binary trees *)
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
      | runLoop (n, depth, _) = runLoop (n - 1, depth, Code.runBinaryTrees depth)

    val (positional, iterations) = parseArgs (CommandLine.arguments (), [], 1)
    val maxDepth =
      case positional of
        s :: _ => (case Int.fromString s of SOME n => n | NONE => 14)
      | [] => 14
    val lines = runLoop (iterations, maxDepth, [])
  in
    app (fn line => print (line ^ "\n")) lines
  end
