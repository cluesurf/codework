DEFINE FUNCTION fn::safe_divides($divisor: int, $dividend: int) -> bool {
  RETURN $divisor != 0 && ($dividend % $divisor == 0);
};

DEFINE TABLE probe SCHEMAFULL;
DEFINE FIELD count ON probe TYPE int;
CREATE probe:state SET count = 0;

DEFINE FUNCTION fn::probe_side_effect() -> bool {
  UPDATE probe:state SET count += 1;
  RETURN true;
};

LET $safe = fn::safe_divides(0, 10);
LET $short = true || fn::probe_side_effect();
RETURN { safe: $safe, short: $short, probe_count: (SELECT VALUE count FROM ONLY probe:state) };
