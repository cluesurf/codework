contract UsernameParser {
  fn parseUsername(raw: string) -> Option<string> {
    guard raw != "" else {
      return None;
    };
    let handle: string = "@" + raw;
    return Some(handle);
  }

  entry verify_parser() {
    guard parseUsername("") == None;
    guard parseUsername("ada") == Some("@ada");
  }
}
