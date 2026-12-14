pub fn http_label(code: Int) -> String {
  case code {
    200 -> "ok"
    404 -> "not_found"
    500 -> "server_error"
    _ -> "other"
  }
}

pub fn demo() -> #(String, String, String) {
  #(http_label(200), http_label(404), http_label(418))
}
