{$mode objfpc}{$H+}{$B-}
program ShortCircuitLogic;

var
  ProbeCount: Integer = 0;

function SafeDivides(Divisor, Dividend: Integer): Boolean;
begin
  Result := (Divisor <> 0) and ((Dividend mod Divisor) = 0);
end;

function ProbeSideEffect: Boolean;
begin
  Inc(ProbeCount);
  Result := True;
end;

var
  Reached: Boolean;
begin
  WriteLn(SafeDivides(0, 10));
  Reached := True or ProbeSideEffect;
  WriteLn(Reached, ' probes=', ProbeCount);
end.
