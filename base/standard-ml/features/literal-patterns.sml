fun httpLabel 200 = "ok"
  | httpLabel 404 = "not_found"
  | httpLabel 500 = "server_error"
  | httpLabel _ = "other"

val () =
  print (
    httpLabel 200 ^ ", " ^
    httpLabel 404 ^ ", " ^
    httpLabel 418 ^ "\n"
  )
