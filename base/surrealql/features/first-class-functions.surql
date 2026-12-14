LET $ops = [
  |$x: int| $x + 1,
  |$x: int| $x * $x,
];

LET $value = 3;
FOR $op IN $ops {
  LET $value = $op($value);
};

RETURN $value;
