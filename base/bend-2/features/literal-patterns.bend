def http_label(code: U64) -> String:
  match code:
    case 200:
      "ok"
    case 404:
      "not_found"
    case 500:
      "server_error"
    case _:
      "other"

def main() -> String & String & String:
  (http_label(200), http_label(404), http_label(418))
