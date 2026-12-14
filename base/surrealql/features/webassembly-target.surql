-- SurrealQL executes identically inside the embedded SurrealDB WebAssembly engine
DEFINE FUNCTION fn::add($a: int, $b: int) -> int {
  RETURN $a + $b;
};

RETURN fn::add(20, 22);
