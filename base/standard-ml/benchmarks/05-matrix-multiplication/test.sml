local
  fun parseArgs ([], pos, iters) = (rev pos, iters)
    | parseArgs ("--iterations" :: v :: rest, pos, iters) =
        let
          val next = case Int.fromString v of SOME n => if n > 0 then n else iters | NONE => iters
        in
          parseArgs (rest, pos, next)
        end
    | parseArgs (x :: rest, pos, iters) = parseArgs (rest, x :: pos, iters)

  fun runLoop (0, _, _, _, last) = last
    | runLoop (n, size, left, right, _) =
        runLoop (n - 1, size, left, right, Code.multiplyMatrices (size, left, right))
in
  val () =
    let
      val (positional, iterations) = parseArgs (CommandLine.arguments (), [], 1)
      val stream = TextIO.openIn (hd positional)
      val content = TextIO.inputAll stream
      val () = TextIO.closeIn stream
      val (size, left, right) = Code.parseMatrices content
      val lines = runLoop (iterations, size, left, right, [])
    in
      app (fn line => print (line ^ "\n")) lines
    end
end
