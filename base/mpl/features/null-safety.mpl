fn findCity(code: String) -> Option<String> {
  if code == "BKY" {
    return Some("Berkeley");
  }
  return None;
}

let known: String = findCity("BKY").unwrap_or("unknown");   // "Berkeley"
let missing: String = findCity("ZZZ").unwrap_or("unknown"); // "unknown"
