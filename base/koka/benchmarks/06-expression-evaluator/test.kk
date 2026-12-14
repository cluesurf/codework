import std/os/env
import std/os/path
import std/os/file
import std/num/float64
import code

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
  val file-path = match get-args()
    Cons(p, _) -> p
    Nil -> throw("Usage: program <input_file>")

  val content = read-text-file(file-path.path)
  content.split("\n").foreach fn(raw-line)
    val line = raw-line.trim
    if !line.is-empty && !line.starts-with("#").is-just then
      match evaluate(line)
        Err(tag) -> println("error " ++ tag)
        Ok(v) ->
          val abs-v = if v < 0.0 then 0.0 - v else v
          val norm = if abs-v < 1.0e-12 then 0.0 else v
          println("ok " ++ format-fixed(norm, 6))
