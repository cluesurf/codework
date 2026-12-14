(* Functions accept and invoke other functions directly as arguments *)
applyTwice[operation_, value_] := operation[operation[value]];

Print[applyTwice[# + 3 &, 4]]; (* 10 *)
Print[applyTwice[# * 2 &, 3]]; (* 12 *)
