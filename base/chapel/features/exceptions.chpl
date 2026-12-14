class NonPositiveError : Error {
  proc init(msg: string) {
    super.init(msg);
  }
}

proc parsePositive(text: string): int throws {
  const value = text: int;
  if value <= 0 {
    throw new owned NonPositiveError("must be positive: " + text);
  }
  return value;
}

proc safePositive(text: string): int {
  try {
    return parsePositive(text);
  } catch e: Error {
    return 0;
  }
}

assert(safePositive("12") == 12);
assert(safePositive("-4") == 0);
writeln(safePositive("12"), " ", safePositive("-4"));
