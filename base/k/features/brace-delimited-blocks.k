/ Curly braces delimit function blocks; brackets group branch bodies.
clamp:{[value;low;high]
  $[value<low;  [result:low;  result];
    value>high; [result:high; result];
    value]}

clamp[15;0;10]   / 10
clamp[-3;0;10]   / 0
clamp[7;0;10]    / 7
