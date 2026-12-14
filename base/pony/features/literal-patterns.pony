primitive HttpStatus
  fun http_label(code: U16): String =>
    match code
    | 200 => "ok"
    | 404 => "not_found"
    | 500 => "server_error"
    else
      "other"
    end

actor Main
  new create(env: Env) =>
    env.out.print(HttpStatus.http_label(200)) // ok
    env.out.print(HttpStatus.http_label(404)) // not_found
    env.out.print(HttpStatus.http_label(418)) // other
