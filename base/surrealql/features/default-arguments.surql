DEFINE FUNCTION fn::greet($name: string, $punctuation: option<string>) -> string {
  LET $mark = $punctuation ?? "!";
  RETURN string::concat("Hello, ", $name, $mark);
};

RETURN {
  defaulted: fn::greet("Ada"),
  custom: fn::greet("Ada", "?"),
};
