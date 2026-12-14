library "multiline_strings";

fn BuildAddress() -> String {
  let address: String = """
    Line 1
    Line 2
    """;
  return address;
}
