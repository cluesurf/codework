-- SurrealQL embeds sandboxed JavaScript blocks with typed host parameters
DEFINE FUNCTION fn::add_fast($a: int, $b: int) -> int {
  RETURN function($a, $b) {
    return $a + $b;
  };
};

RETURN fn::add_fast(19, 23);
