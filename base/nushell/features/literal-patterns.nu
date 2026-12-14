def http-label [code: int]: nothing -> string {
  match $code {
    200 => "ok"
    404 => "not_found"
    500 => "server_error"
    _ => "other"
  }
}

print (http-label 200)
print (http-label 404)
print (http-label 418)
