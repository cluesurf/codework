import std/os/env
import std/num/float64
import std/num/int32
import code

extern import
  c file "binary-io.c"

extern c-read-bin-hex(path : string) : io string
  c "kk_read_bin_hex"

extern c-write-bin-hex(path : string, hex : string) : io int32
  c "kk_write_bin_hex"

fun hex-digit-val(c : char) : int
  if c >= '0' && c <= '9' then c.int - 48
  else if c >= 'a' && c <= 'f' then c.int - 87
  else if c >= 'A' && c <= 'F' then c.int - 55
  else 0

fun hex-to-bytes-vec(hex : string) : exn vector<int>
  val cs = hex.list.vector
  val n = cs.length / 2
  vector-init(n) fn(i)
    hex-digit-val(cs[i * 2]) * 16 + hex-digit-val(cs[i * 2 + 1])

fun is-ws-byte(b : int) : bool
  b == 32 || b == 9 || b == 10 || b == 13

fun parse-p6-header(input-bytes : vector<int>) : <exn,div> (int, int, int)
  val total = input-bytes.length
  var idx := 0
  var tokens : list<string> := Nil
  var tok-count := 0
  var chars : list<char> := Nil

  while { tok-count < 4 && idx < total }
    while { idx < total && is-ws-byte(input-bytes[idx]) }
      idx := idx + 1
    if idx < total && input-bytes[idx] == 35 then
      while { idx < total && input-bytes[idx] != 10 }
        idx := idx + 1
    else
      chars := Nil
      while { idx < total && !is-ws-byte(input-bytes[idx]) && input-bytes[idx] != 35 }
        chars := Cons(char(input-bytes[idx]), chars)
        idx := idx + 1
      match chars
        Nil -> ()
        _ ->
          tokens := Cons(chars.reverse.string, tokens)
          tok-count := tok-count + 1

  val ordered = tokens.reverse
  match ordered
    Cons("P6", Cons(ws, Cons(hs, Cons(ms, _)))) ->
      val w = parse-int(ws).default(0)
      val h = parse-int(hs).default(0)
      val maxv = parse-int(ms).default(0)
      if w <= 0 || h <= 0 || maxv != 255 then throw("Invalid P6 header")
      (w, h, idx + 1)
    _ -> throw("Invalid P6 PPM magic")

fun pow10-int(d : int) : int
  var acc := 1
  for(1, d) fn(_)
    acc := acc * 10
  acc

fun pad-left-zero(s : string, width : int) : string
  val len = s.count
  if len >= width then s
  else
    var padding := ""
    for(1, width - len) fn(_)
      padding := padding ++ "0"
    padding ++ s

fun format-fixed(x : float64, decimals : int) : string
  val scale-int = pow10-int(decimals)
  val scale = scale-int.float64
  val neg = x < 0.0
  val abs-x = if neg then 0.0 - x else x
  val scaled = floor(abs-x * scale + 0.5).int
  val int-part = scaled / scale-int
  val frac-part = scaled % scale-int
  val sign = if neg && scaled != 0 then "-" else ""
  sign ++ int-part.show ++ "." ++ pad-left-zero(frac-part.show, decimals)

pub fun main()
  val args = get-args()
  val (in-path, out-path, out-w, out-h) = match args
    Cons(ip, Cons(op, Cons(ws, Cons(hs, _)))) ->
      val w = parse-int(ws).default(0)
      val h = parse-int(hs).default(0)
      if w <= 0 || h <= 0 then throw("Invalid output dimensions")
      (ip, op, w, h)
    _ -> throw("Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]")

  val hex-in = c-read-bin-hex(in-path)
  val input-bytes = hex-to-bytes-vec(hex-in)
  val (in-w, in-h, data-offset) = parse-p6-header(input-bytes)
  val in-count = in-w * in-h
  if input-bytes.length < data-offset + in-count * 3 then throw("Truncated P6 pixel payload")

  val (pgm-hex, min-byte, max-byte, total-sum) = process-image(input-bytes, in-w, in-h, data-offset, out-w, out-h)

  val ok = c-write-bin-hex(out-path, pgm-hex)
  if ok == 0.int32 then throw("Failed to write output PGM")

  val mean = total-sum.float64 / (out-w * out-h).float64
  println("dimensions " ++ out-w.show ++ "x" ++ out-h.show ++ " min " ++ min-byte.show ++ " max " ++ max-byte.show ++ " mean " ++ format-fixed(mean, 4) ++ " sum " ++ total-sum.show)
