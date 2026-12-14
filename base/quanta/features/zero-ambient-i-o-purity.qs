contract NameNormalizer {
  // Pure function with no reads/writes and zero clock, filesystem, or env access
  fn normalize_name(s: string) -> string {
    return s.trim();
  }

  entry verify_pure() {
    guard normalize_name(" Ada ") == "Ada";
  }
}
