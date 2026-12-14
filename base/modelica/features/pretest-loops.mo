function halvings
  input Integer startValue;
  output Integer steps;
protected
  Integer n := startValue;
algorithm
  steps := 0;
  while n > 1 loop
    n := div(n, 2);
    steps := steps + 1;
  end while;
end halvings;
