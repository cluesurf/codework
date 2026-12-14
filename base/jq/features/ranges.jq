def steppedSum($start; $stop; $step):
  [range($start; $stop + 1; $step)] | add;

steppedSum(2; 10; 2)
