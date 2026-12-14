(* Harness for ML word frequency *)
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

    fun runLoop (0, _, _, last) = last
      | runLoop (n, raw, topN, _) = runLoop (n - 1, raw, topN, Code.countWords (raw, topN))

    val (positional, iterations) = parseArgs (CommandLine.arguments (), [], 1)
    val path = hd positional
    val topN =
      case tl positional of
        s :: _ => (case Int.fromString s of SOME n => n | NONE => 10)
      | [] => 10
    val stream = BinIO.openIn path
    val raw = BinIO.inputAll stream
    val () = BinIO.closeIn stream
    val lines = runLoop (iterations, raw, topN, [])
  in
    app (fn line => print (line ^ "\n")) lines
  end
