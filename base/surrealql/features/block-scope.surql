LET $total = 10;
LET $inner_total = {
  LET $total = 25;
  RETURN $total;
};

RETURN [$inner_total, $total];
