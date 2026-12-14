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
    | runLoop (n, raw, outW, outH, _) =
        runLoop (n - 1, raw, outW, outH, Code.processImage (raw, outW, outH))
in
  val () =
    let
      val (positional, iterations) = parseArgs (CommandLine.arguments (), [], 1)
      val inputPath = List.nth (positional, 0)
      val outputPath = List.nth (positional, 1)
      val outW = valOf (Int.fromString (List.nth (positional, 2)))
      val outH = valOf (Int.fromString (List.nth (positional, 3)))
      val inStream = BinIO.openIn inputPath
      val raw = BinIO.inputAll inStream
      val () = BinIO.closeIn inStream
      val emptyOut = (Word8Vector.fromList [], 0, 0, 0.0, 0 : Int64.int)
      val (pgmBytes, minB, maxB, mean, pixelSum) = runLoop (iterations, raw, outW, outH, emptyOut)
      val outStream = BinIO.openOut outputPath
      val () = BinIO.output (outStream, pgmBytes)
      val () = BinIO.closeOut outStream
    in
      print ("dimensions " ^ Int.toString outW ^ "x" ^ Int.toString outH ^
             " min " ^ Int.toString minB ^
             " max " ^ Int.toString maxB ^
             " mean " ^ Code.formatReal4 mean ^
             " sum " ^ Int64.toString pixelSum ^ "\n")
    end
end
