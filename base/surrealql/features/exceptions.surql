DEFINE FUNCTION fn::parse_positive($text: string) -> int {
  LET $n = <int>$text;
  IF $n <= 0 {
    THROW "expected a positive integer";
  };
  RETURN $n;
};

DEFINE FUNCTION fn::safe_parse($text: string) -> int {
  LET $n = <int>$text;
  RETURN IF $n > 0 { fn::parse_positive($text) } ELSE { 0 };
};

RETURN [fn::safe_parse("-4"), fn::safe_parse("12")];
