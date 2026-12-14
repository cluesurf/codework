/ `while` evaluates its condition before every iteration (0 runs when n <= 1).
halvings:{[number]
  steps:0
  while[number>1;
    number:_number%2
    steps+:1]
  steps}

halvings 16   / 4
halvings 1    / 0
