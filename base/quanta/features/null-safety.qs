contract CityLookup {
  fn findCity(code: string) -> Option<string> {
    if code == "BKY" {
      return Some("Berkeley");
    }
    return None;
  }

  fn resolveCity(code: string) -> string {
    match findCity(code) {
      Some(city) => return city,
      None => return "unknown",
    }
  }

  entry verify_lookup() {
    guard resolveCity("BKY") == "Berkeley";
    guard resolveCity("ZZZ") == "unknown";
  }
}
