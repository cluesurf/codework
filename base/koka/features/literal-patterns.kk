pub fun http-label(code : int) : string
  match code
    200 -> "ok"
    404 -> "not_found"
    500 -> "server_error"
    _ -> "other"

pub fun main()
  println(http-label(200))
  println(http-label(404))
  println(http-label(418))
