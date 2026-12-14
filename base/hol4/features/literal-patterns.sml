fun httpLabel (code : int) : string =
  case code of
      200 => "ok"
    | 404 => "not_found"
    | 500 => "server_error"
    | _ => "other"

val ok = httpLabel 200
val missing = httpLabel 404
val teapot = httpLabel 418
val checked = (ok = "ok") andalso (missing = "not_found") andalso (teapot = "other")
