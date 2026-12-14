(* HoldAll passes arguments unevaluated so each reference reevaluates them *)
ticks = 0;
nextTick[] := (ticks += 1);

SetAttributes[repeatTwice, HoldAll];
repeatTwice[valueExpression_] := valueExpression + valueExpression;

Print[repeatTwice[nextTick[]]]; (* 3 from ticks 1 + 2 *)
Print[repeatTwice[nextTick[]]]; (* 7 from ticks 3 + 4 *)
