#include "share/atspre_staload.hats"

datatype result (a: t@ype, e: t@ype) =
  | Ok (a, e) of (a)
  | Err (a, e) of (e)

fun is_digits (text: String): bool = let
  val [n:int] text = text
  val length = string_length (text)
  fun loop {i:nat | i <= n} .<n - i>. (index: size_t i): bool =
    if index >= length then true
    else let
      val ch = string_get_at (text, index)
    in
      if ch >= '0' && ch <= '9' then loop (index + i2sz 1) else false
    end
in
  length > i2sz 0 && loop (i2sz 0)
end

fun parse_port (text: String): result (int, string) =
  if not (is_digits (text)) then Err ("invalid port")
  else let
    val port = g0string2int (text)
  in
    if port >= 1 && port <= 65535 then Ok (port)
    else Err ("out of range")
  end

implement main0 () = let
  val () = case+ parse_port ("8080") of
    | Ok (port) => assertloc (port = 8080)
    | Err (_) => assertloc (false)
  val () = case+ parse_port ("0") of
    | Err (message) => assertloc (message = "out of range")
    | Ok (_) => assertloc (false)
  val () = case+ parse_port ("abc") of
    | Err (message) => assertloc (message = "invalid port")
    | Ok (_) => assertloc (false)
in
  println! ("ok")
end
