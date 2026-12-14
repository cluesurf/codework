(* Harness for ML concurrent tasks *)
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

    fun trim s =
      Substring.string (Substring.dropr Char.isSpace (Substring.dropl Char.isSpace (Substring.full s)))

    fun parseJobs content =
      let
        val lines = String.fields (fn c => c = #"\n") content
        fun collect ([], acc) = rev acc
          | collect (raw :: rest, acc) =
              let val line = trim raw in
                if String.size line = 0 orelse String.sub (line, 0) = #"#" then
                  collect (rest, acc)
                else
                  case String.tokens Char.isSpace line of
                    id :: msStr :: _ =>
                      let val ms = getOpt (LargeInt.fromString msStr, 1000) in
                        collect (rest, (id, ms) :: acc)
                      end
                  | _ => collect (rest, acc)
              end
      in
        collect (lines, [])
      end

    fun runLoop (0, _, _, _, last) = last
      | runLoop (n, baseUrl, jobs, conc, _) =
          runLoop (n - 1, baseUrl, jobs, conc, Code.runJobs (baseUrl, jobs, conc))

    val (positional, iterations) = parseArgs (CommandLine.arguments (), [], 1)
    val baseUrl = List.nth (positional, 0)
    val jobsFile = List.nth (positional, 1)
    val concurrency = getOpt (Int.fromString (List.nth (positional, 2)), 1)
    val stream = TextIO.openIn jobsFile
    val content = TextIO.inputAll stream
    val () = TextIO.closeIn stream
    val jobs = parseJobs content
    val lines = runLoop (iterations, baseUrl, jobs, concurrency, [])
  in
    app (fn line => print (line ^ "\n")) lines
  end
