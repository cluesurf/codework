(* Binary P6 PPM to P5 PGM image pipeline in classic ML (Poly/ML) *)
structure Code = struct
  fun clampInt (v, lo, hi) =
    if v < lo then lo else if v > hi then hi else v

  fun isWs b = b = 32 orelse b = 9 orelse b = 10 orelse b = 13

  fun parseP6Header (raw : Word8Vector.vector) : int * int * int =
    let
      val len = Word8Vector.length raw
      fun byteAt i = Word8.toInt (Word8Vector.sub (raw, i))
      fun skipWs i = if i < len andalso isWs (byteAt i) then skipWs (i + 1) else i
      fun skipComment i = if i < len andalso byteAt i <> 10 then skipComment (i + 1) else i
      fun readTok (i, acc) =
        if i < len andalso not (isWs (byteAt i)) andalso byteAt i <> 35 then
          readTok (i + 1, Char.chr (byteAt i) :: acc)
        else (String.implode (rev acc), i)

      fun loop (i, toks) =
        if length toks >= 4 orelse i >= len then (rev toks, i)
        else
          let val i1 = skipWs i in
            if i1 < len andalso byteAt i1 = 35 then loop (skipComment i1, toks)
            else
              let val (tok, i2) = readTok (i1, []) in
                if String.size tok > 0 then loop (i2, tok :: toks) else (rev toks, i2)
              end
          end

      val (toks, endIdx) = loop (0, [])
    in
      case toks of
        ["P6", wStr, hStr, "255"] =>
          (valOf (Int.fromString wStr), valOf (Int.fromString hStr), endIdx + 1)
      | _ => raise Fail "Expected binary P6 PPM with maxval 255"
    end

  fun formatReal4 v =
    let
      val raw = Real.fmt (StringCvt.FIX (SOME 4)) v
    in
      String.translate (fn #"~" => "-" | c => String.str c) raw
    end

  fun processImage (raw : Word8Vector.vector, outW : int, outH : int)
      : Word8Vector.vector * int * int * real * LargeInt.int =
    let
      val (inW, inH, offset) = parseP6Header raw
      val inPixels = inW * inH
      val gray = Array.array (inPixels, 0.0)

      fun fillGray i =
        if i >= inPixels then ()
        else
          let
            val p = offset + i * 3
            val r = Real.fromInt (Word8.toInt (Word8Vector.sub (raw, p)))
            val g = Real.fromInt (Word8.toInt (Word8Vector.sub (raw, p + 1)))
            val b = Real.fromInt (Word8.toInt (Word8Vector.sub (raw, p + 2)))
          in
            Array.update (gray, i, 0.299 * r + 0.587 * g + 0.114 * b);
            fillGray (i + 1)
          end
      val () = fillGray 0

      val outPixels = outW * outH
      val resized = Array.array (outPixels, 0.0)

      fun resizeY dy =
        if dy >= outH then ()
        else
          let
            val sy = if outH > 1 then Real.fromInt (dy * (inH - 1)) / Real.fromInt (outH - 1) else 0.0
            val y0 = Real.floor sy
            val y1 = if y0 + 1 < inH then y0 + 1 else inH - 1
            val fy = sy - Real.fromInt y0
            val omfy = 1.0 - fy
            val row0 = y0 * inW
            val row1 = y1 * inW
            val dstRow = dy * outW
            fun resizeX dx =
              if dx >= outW then ()
              else
                let
                  val sx = if outW > 1 then Real.fromInt (dx * (inW - 1)) / Real.fromInt (outW - 1) else 0.0
                  val x0 = Real.floor sx
                  val x1 = if x0 + 1 < inW then x0 + 1 else inW - 1
                  val fx = sx - Real.fromInt x0
                  val omfx = 1.0 - fx
                  val v =
                    omfx * omfy * Array.sub (gray, row0 + x0) +
                    fx * omfy * Array.sub (gray, row0 + x1) +
                    omfx * fy * Array.sub (gray, row1 + x0) +
                    fx * fy * Array.sub (gray, row1 + x1)
                in
                  Array.update (resized, dstRow + dx, v);
                  resizeX (dx + 1)
                end
          in
            resizeX 0;
            resizeY (dy + 1)
          end
      val () = resizeY 0

      val weights = Vector.fromList [1.0, 4.0, 6.0, 4.0, 1.0]
      val blurred = Array.array (outPixels, 0.0)

      fun blurY y =
        if y >= outH then ()
        else
          let
            val outRow = y * outW
            fun blurX x =
              if x >= outW then ()
              else
                let
                  fun sumKy (ky, acc) =
                    if ky > 2 then acc
                    else
                      let
                        val syRow = clampInt (y + ky, 0, outH - 1) * outW
                        val wy = Vector.sub (weights, ky + 2)
                        fun sumKx (kx, a) =
                          if kx > 2 then a
                          else
                            let
                              val sxCol = clampInt (x + kx, 0, outW - 1)
                              val wx = Vector.sub (weights, kx + 2)
                            in
                              sumKx (kx + 1, a + Array.sub (resized, syRow + sxCol) * wy * wx)
                            end
                      in
                        sumKy (ky + 1, sumKx (~2, acc))
                      end
                in
                  Array.update (blurred, outRow + x, sumKy (~2, 0.0) / 256.0);
                  blurX (x + 1)
                end
          in
            blurX 0;
            blurY (y + 1)
          end
      val () = blurY 0

      val edges = Array.array (outPixels, 0.0)
      val minVal = ref Real.posInf
      val maxVal = ref Real.negInf

      fun sobelY y =
        if y >= outH then ()
        else
          let
            val ym1 = clampInt (y - 1, 0, outH - 1) * outW
            val y0 = y * outW
            val yp1 = clampInt (y + 1, 0, outH - 1) * outW
            fun sobelX x =
              if x >= outW then ()
              else
                let
                  val l = clampInt (x - 1, 0, outW - 1)
                  val r = clampInt (x + 1, 0, outW - 1)
                  val tl = Array.sub (blurred, ym1 + l)
                  val tc = Array.sub (blurred, ym1 + x)
                  val tr = Array.sub (blurred, ym1 + r)
                  val ml = Array.sub (blurred, y0 + l)
                  val mr = Array.sub (blurred, y0 + r)
                  val bl = Array.sub (blurred, yp1 + l)
                  val bc = Array.sub (blurred, yp1 + x)
                  val br = Array.sub (blurred, yp1 + r)
                  val gx = ~tl + tr - 2.0 * ml + 2.0 * mr - bl + br
                  val gy = ~tl - 2.0 * tc - tr + bl + 2.0 * bc + br
                  val mag = Math.sqrt (gx * gx + gy * gy)
                in
                  Array.update (edges, y0 + x, mag);
                  if mag < !minVal then minVal := mag else ();
                  if mag > !maxVal then maxVal := mag else ();
                  sobelX (x + 1)
                end
          in
            sobelX 0;
            sobelY (y + 1)
          end
      val () = sobelY 0

      val span = !maxVal - !minVal
      val minB = ref 255
      val maxB = ref 0
      val pixelSum = ref (0 : LargeInt.int)
      val pixelBuf = Word8Array.array (outPixels, 0w0)

      val () =
        if span < 1e~12 then (minB := 0; maxB := 0)
        else
          let
            val scale = 255.0 / span
            fun normLoop i =
              if i >= outPixels then ()
              else
                let
                  val v = clampInt (Real.floor ((Array.sub (edges, i) - !minVal) * scale + 0.5), 0, 255)
                in
                  Word8Array.update (pixelBuf, i, Word8.fromInt v);
                  if v < !minB then minB := v else ();
                  if v > !maxB then maxB := v else ();
                  pixelSum := !pixelSum + LargeInt.fromInt v;
                  normLoop (i + 1)
                end
          in
            normLoop 0
          end

      val headerBytes = Byte.stringToBytes ("P5\n" ^ Int.toString outW ^ " " ^ Int.toString outH ^ "\n255\n")
      val pgmBytes = Word8Vector.concat [headerBytes, Word8Array.vector pixelBuf]
      val mean = Real.fromLargeInt (!pixelSum) / Real.fromInt outPixels
    in
      (pgmBytes, !minB, !maxB, mean, !pixelSum)
    end
end
