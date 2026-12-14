local
  fun parseArgs ([], pos, iters) = (rev pos, iters)
    | parseArgs ("--iterations" :: v :: rest, pos, iters) =
        let
          val next = case Int.fromString v of SOME n => if n > 0 then n else iters | NONE => iters
        in
          parseArgs (rest, pos, next)
        end
    | parseArgs (x :: rest, pos, iters) = parseArgs (rest, x :: pos, iters)

  fun trim s =
    Substring.string (Substring.dropr Char.isSpace (Substring.dropl Char.isSpace (Substring.full s)))

  fun parseJobs content =
    let
      val rawLines = String.fields (fn c => c = #"\n") content
      fun collect ([], acc) = rev acc
        | collect (raw :: rest, acc) =
            let val line = trim raw in
              if String.size line = 0 orelse String.sub (line, 0) = #"#" then
                collect (rest, acc)
              else
                case String.tokens Char.isSpace line of
                  id :: ms :: _ =>
                    collect (rest, (id, getOpt (Int64.fromString ms, 1000)) :: acc)
                | _ => collect (rest, acc)
            end
    in
      collect (rawLines, [])
    end

  fun runLoop (0, _, _, _, last) = last
    | runLoop (n, url, jobs, conc, _) =
        runLoop (n - 1, url, jobs, conc, Code.runJobs (url, jobs, conc))
in
  val () =
    let
      val (positional, iterations) = parseArgs (CommandLine.arguments (), [], 1)
      val baseUrl = List.nth (positional, 0)
      val jobsPath = List.nth (positional, 1)
      val concurrency = getOpt (Int.fromString (List.nth (positional, 2)), 1)
      val stream = TextIO.openIn jobsPath
      val content = TextIO.inputAll stream
      val () = TextIO.closeIn stream
      val jobs = parseJobs content
      val lines = runLoop (iterations, baseUrl, jobs, concurrency, [])
    in
      app (fn line => print (line ^ "\n")) lines
    end
end
