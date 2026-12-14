(* Dense IEEE-754 double i-k-j matrix multiplication in classic ML (Poly/ML) *)
structure Code = struct
  fun toAsciiMinus s =
    String.translate (fn #"~" => "-" | c => String.str c) s

  fun formatReal6 (v : real) : string =
    let
      val clean = if Real.abs v < 1e~12 then 0.0 else v
      val text = toAsciiMinus (Real.fmt (StringCvt.FIX (SOME 6)) clean)
    in
      if text = "-0.000000" then "0.000000" else text
    end

  fun parseRealAscii (s : string) : real =
    let
      val smlStr = String.translate (fn #"-" => "~" | c => String.str c) s
    in
      case Real.fromString smlStr of
        SOME v => v
      | NONE => raise Fail ("Invalid float: " ^ s)
    end

  fun parseMatrices (content : string) : int * real array * real array =
    let
      val tokens = String.tokens Char.isSpace content
      val size = valOf (Int.fromString (hd tokens))
      val count = size * size
      val left = Array.array (count, 0.0)
      val right = Array.array (count, 0.0)
      fun fill (_, [], _) = []
        | fill (arr, xs, i) =
            if i >= count then xs
            else (Array.update (arr, i, parseRealAscii (hd xs)); fill (arr, tl xs, i + 1))
      val rest = fill (left, tl tokens, 0)
      val _ = fill (right, rest, 0)
    in
      (size, left, right)
    end

  fun multiplyMatrices (size : int, left : real array, right : real array) : string list =
    let
      val count = size * size
      val product = Array.array (count, 0.0)

      fun colLoop (rowOff, pivOff, factor, col) =
        if col >= size then ()
        else
          let
            val idx = rowOff + col
            val v = Array.sub (product, idx) + factor * Array.sub (right, pivOff + col)
          in
            Array.update (product, idx, v);
            colLoop (rowOff, pivOff, factor, col + 1)
          end

      fun pivotLoop (rowOff, pivot) =
        if pivot >= size then ()
        else
          let
            val factor = Array.sub (left, rowOff + pivot)
          in
            colLoop (rowOff, pivot * size, factor, 0);
            pivotLoop (rowOff, pivot + 1)
          end

      fun rowLoop row =
        if row >= size then ()
        else (pivotLoop (row * size, 0); rowLoop (row + 1))

      val () = rowLoop 0

      fun traceLoop (i, acc) =
        if i >= size then acc
        else traceLoop (i + 1, acc + Array.sub (product, i * size + i))

      fun sumLoop (i, acc) =
        if i >= count then acc
        else sumLoop (i + 1, acc + Array.sub (product, i))

      val trace = traceLoop (0, 0.0)
      val totalSum = sumLoop (0, 0.0)
      val mid = size div 2
      val c00 = Array.sub (product, 0)
      val cmid = Array.sub (product, mid * size + mid)
      val clast = Array.sub (product, count - 1)
    in
      [
        "size " ^ Int.toString size,
        "trace " ^ formatReal6 trace,
        "sum " ^ formatReal6 totalSum,
        "corners " ^ formatReal6 c00 ^ " " ^ formatReal6 cmid ^ " " ^ formatReal6 clast
      ]
    end
end
