(* Block binds a symbol across dynamic call extent and restores it on exit *)
currentTax = 5;
applyTax[price_] := price + currentTax;

before = applyTax[100];
during = Block[{currentTax = 12}, applyTax[100]];
after = applyTax[100];

Print[{before, during, after}]; (* {105, 112, 105} *)
