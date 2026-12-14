(* && and || hold their arguments and stop once the outcome is determined *)
probeCount = 0;
probeSideEffect[] := (probeCount += 1; True);

safeDivides[divisor_, dividend_] :=
  divisor != 0 && Mod[dividend, divisor] == 0;

Print[safeDivides[0, 10]];                    (* False *)
Print[{True || probeSideEffect[], probeCount}]; (* {True, 0} *)
