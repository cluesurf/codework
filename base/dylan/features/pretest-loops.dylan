define function halvings (n :: <integer>) => (steps :: <integer>)
  let current = n;
  let steps = 0;
  while (current > 1)
    current := floor/(current, 2);
    steps := steps + 1;
  end while;
  steps
end function;

halvings(1);  // 0
halvings(16); // 4
