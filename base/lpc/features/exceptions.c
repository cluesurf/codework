int parse_positive(string text) {
  int value = to_int(text);
  if (value <= 0) {
    throw("Expected positive integer\n");
  }
  return value;
}

int safe_parse(string text) {
  int result;
  string err = catch(result = parse_positive(text));
  return err ? 0 : result;
}
