local
  fun parseIterations ([], acc) = acc
    | parseIterations ("--iterations" :: value :: rest, acc) =
        (case Int.fromString value of
           SOME n => parseIterations (rest, if n > 0 then n else acc)
         | NONE => parseIterations (rest, acc))
    | parseIterations (_ :: rest, acc) = parseIterations (rest, acc)

  fun runLoop (0, last) = last
    | runLoop (n, _) = runLoop (n - 1, Code.greet ())
in
  val () =
    let
      val iterations = parseIterations (CommandLine.arguments (), 1)
      val message = runLoop (iterations, "")
    in
      print (message ^ "\n")
    end
end
