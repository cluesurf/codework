/ Prefix `:` returns immediately from the enclosing function body.
firstEven:{[nums]
  index:0
  while[index<#nums;
    $[0=2!nums index; :nums index; ]
    index+:1]
  -1}

firstEven 1 3 8 10   / 8
firstEven 1 3 5      / -1
