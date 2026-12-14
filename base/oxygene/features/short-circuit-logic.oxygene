namespace ShortCircuitDemo;

var
  probeCount: Integer := 0;

method SafeDivides(divisor, dividend: Integer): Boolean;
begin
  exit (divisor <> 0) and (dividend mod divisor = 0);
end;

method ProbeSideEffect: Boolean;
begin
  inc(probeCount);
  exit true;
end;

method Run: tuple of (Boolean, Boolean, Integer);
begin
  var divResult := SafeDivides(0, 10);
  var orResult := true or ProbeSideEffect;
  exit (divResult, orResult, probeCount);
end;

end.
