// Declared Thrift exception returned on non-positive input
exception InvalidPositiveError {
  1: required string input,
  2: required string reason,
}

service ParserService {
  i32 parsePositive(1: required string text)
    throws (1: InvalidPositiveError invalid),
}
