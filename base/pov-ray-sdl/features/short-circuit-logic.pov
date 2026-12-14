#version 3.7;
#declare ProbeCount = 0;
#macro SafeDivides(Divisor, Dividend)
  (Divisor != 0 & mod(Dividend, Divisor) = 0)
#end
#macro ProbeSideEffect()
  #declare ProbeCount = ProbeCount + 1;
  true
#end
#declare A = SafeDivides(0, 10);
#declare B = (true | ProbeSideEffect());
#debug concat(str(A, 0, 0), " ", str(B, 0, 0), " probes=", str(ProbeCount, 0, 0), "\n")
