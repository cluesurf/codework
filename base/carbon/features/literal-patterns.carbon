library "literal_patterns";

fn HttpLabel(code: i32) -> String {
  match (code) {
    case 200 => {
      return "ok";
    }
    case 404 => {
      return "not_found";
    }
    case 500 => {
      return "server_error";
    }
    default => {
      return "other";
    }
  }
}

fn VerifyLiteralPatterns() -> (String, String, String) {
  return (HttpLabel(200), HttpLabel(404), HttpLabel(418));
}
