let httpLabel = (code: int): string =>
  switch code {
  | 200 => "ok"
  | 404 => "not_found"
  | 500 => "server_error"
  | _ => "other"
  }

assert(httpLabel(200) == "ok")
assert(httpLabel(404) == "not_found")
assert(httpLabel(418) == "other")
Console.log((httpLabel(200), httpLabel(404), httpLabel(418)))
