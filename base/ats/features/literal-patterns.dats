#include "share/atspre_staload.hats"

fun http_label (code: int): string =
  case+ code of
  | 200 => "ok"
  | 404 => "not_found"
  | 500 => "server_error"
  | _ => "other"

implement main0 () = let
  val () = assertloc (http_label (200) = "ok")
  val () = assertloc (http_label (404) = "not_found")
  val () = assertloc (http_label (418) = "other")
in
  println! (http_label (200), ", ", http_label (404), ", ", http_label (418))
end
