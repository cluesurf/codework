import gleam/option.{type Option, None, Some}

pub fn find_city(code: String) -> Option(String) {
  case code {
    "BKY" -> Some("Berkeley")
    _ -> None
  }
}

pub fn city_or_unknown(code: String) -> String {
  option.unwrap(find_city(code), or: "unknown")
}
