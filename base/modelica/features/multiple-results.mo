package DivModDemo
  function divmod
    input Integer dividend;
    input Integer divisor;
    output Integer quotient;
    output Integer remainder;
  algorithm
    quotient := div(dividend, divisor);
    remainder := mod(dividend, divisor);
  end divmod;

  model Check
    Integer q;
    Integer r;
  algorithm
    (q, r) := divmod(17, 5); // q = 3, r = 2
  end Check;
end DivModDemo;
