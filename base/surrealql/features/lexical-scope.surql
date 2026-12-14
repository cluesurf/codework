DEFINE PARAM $base VALUE 10;

DEFINE FUNCTION fn::add_base($x: int) -> int {
  RETURN $x + $base;
};

DEFINE FUNCTION fn::call_with_local() -> int {
  LET $base = 100;
  RETURN fn::add_base(5);
};

RETURN fn::call_with_local();
