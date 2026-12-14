DEFINE FUNCTION fn::record_sign($n: int, $log: array<string>) -> array<string> {
  LET $next = $log;
  IF $n > 0 {
    LET $next = array::push($next, "pos");
  } ELSE IF $n == 0 {
    LET $next = array::push($next, "zero");
  } ELSE {
    LET $next = array::push($next, "neg");
  };
  RETURN $next;
};

LET $log = [];
LET $log = fn::record_sign(5, $log);
LET $log = fn::record_sign(0, $log);
LET $log = fn::record_sign(-3, $log);
RETURN $log;
