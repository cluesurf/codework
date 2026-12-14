LET $sum = 0;

FOR $n IN 2..=10 {
  IF $n % 2 == 0 {
    LET $sum = $sum + $n;
  };
};

RETURN $sum;
