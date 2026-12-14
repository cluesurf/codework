int parsePositive(String text) {
  int value = Integer.parseInt(text);
  if (value <= 0) {
    throw new IllegalArgumentException("Must be positive");
  }
  return value;
}

int safeParsePositive(String text) {
  try {
    return parsePositive(text);
  } catch (IllegalArgumentException error) {
    return 0;
  }
}
