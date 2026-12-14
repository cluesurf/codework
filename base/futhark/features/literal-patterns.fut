def http_label (code: i64) : []u8 =
  match code
  case 200 -> "ok"
  case 404 -> "not_found"
  case 500 -> "server_error"
  case _ -> "other"

entry main : ([]u8, []u8, []u8) =
  (http_label 200, http_label 404, http_label 418)
