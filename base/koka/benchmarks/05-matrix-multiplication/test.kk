import std/os/env
import std/os/path
import std/os/file
import std/num/float64
import code

fun is-ws(c : char) : bool
  c == ' ' || c == '\t' || c == '\n' || c == '\r'

fun split-whitespace(text : string) : vector<string>
  var tokens : list<string> := Nil
  var cur : list<char> := Nil
  text.list.foreach fn(c)
    if is-ws(c) then
      match cur
        Nil -> ()
        _ ->
          tokens := Cons(cur.reverse.string, tokens)
          cur := Nil
    else
      cur := Cons(c, cur)
  match cur
    Nil -> ()
    _ -> tokens := Cons(cur.reverse.string, tokens)
  vector(tokens.reverse)

fun parse-f64-chars(cs : list<char>) : div maybe<float64>
  var cur := cs
  var neg := False
  var ok := True
  match cur
    Cons('-', rest) ->
      neg := True
      cur := rest
    Cons('+', rest) ->
      cur := rest
    _ -> ()
  var int-part := 0.0
  var has-int := False
  var done-int := False
  while { !done-int }
    match cur
      Cons(c, rest) | c >= '0' && c <= '9' ->
        has-int := True
        int-part := int-part * 10.0 + (c.int - 48).float64
        cur := rest
      _ -> done-int := True
  if !has-int then ok := False
  var frac-part := 0.0
  var frac-div := 1.0
  var has-frac := False
  var done-frac := False
  if ok then
    match cur
      Cons('.', rest) ->
        cur := rest
        while { !done-frac }
          match cur
            Cons(c, r2) | c >= '0' && c <= '9' ->
              has-frac := True
              frac-part := frac-part * 10.0 + (c.int - 48).float64
              frac-div := frac-div * 10.0
              cur := r2
            _ -> done-frac := True
        if !has-frac then ok := False
      _ -> ()
  var exp-val := 0
  var exp-neg := False
  var has-exp := False
  var done-exp := False
  if ok then
    match cur
      Cons(e, rest) | e == 'e' || e == 'E' ->
        cur := rest
        match cur
          Cons('-', r2) ->
            exp-neg := True
            cur := r2
          Cons('+', r2) ->
            cur := r2
          _ -> ()
        while { !done-exp }
          match cur
            Cons(c, r2) | c >= '0' && c <= '9' ->
              has-exp := True
              exp-val := exp-val * 10 + (c.int - 48)
              cur := r2
            _ -> done-exp := True
        if !has-exp then ok := False
      _ -> ()
  if !ok then Nothing
  else match cur
    Nil ->
      val base = int-part + frac-part / frac-div
      val v =
        if exp-val > 0 then
          val scale = pow(10.0, exp-val.float64)
          if exp-neg then base / scale else base * scale
        else base
      Just(if neg then 0.0 - v else v)
    _ -> Nothing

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
  val tokens = split-whitespace(content)
  if tokens.length < 1 then throw("Empty matrix file")

  val n = match parse-int(tokens[0])
    Just(v) | v >= 1 -> v
    _ -> throw("Invalid matrix size")

  val count = n * n
  if tokens.length < 1 + 2 * count then throw("Insufficient matrix entries")

  var a := vector(count, 0.0)
  var b := vector(count, 0.0)
  for(0, count - 1) fn(i)
    match parse-f64-chars(tokens[1 + i].list)
      Just(v) -> a[i] := v
      Nothing -> throw("Invalid float in A")
    match parse-f64-chars(tokens[1 + count + i].list)
      Just(v) -> b[i] := v
      Nothing -> throw("Invalid float in B")

  val (trace, total-sum, c00, cmid, clast) = multiply-and-summarize(n, a, b)

  println("size " ++ n.show)
  println("trace " ++ format-fixed(trace, 6))
  println("sum " ++ format-fixed(total-sum, 6))
  println("corners " ++ format-fixed(c00, 6) ++ " " ++ format-fixed(cmid, 6) ++ " " ++ format-fixed(clast, 6))
