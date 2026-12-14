program ShortCircuitLogic;

{$APPTYPE CONSOLE}
{$BOOLEVAL OFF}

var
  ProbeCount: Integer = 0;

function SafeDivides(Divisor, Dividend: Integer): Boolean;
begin
  Result := (Divisor <> 0) and (Dividend mod Divisor = 0);
end;

function ProbeSideEffect: Boolean;
begin
  Inc(ProbeCount);
  Result := True;
end;

begin
  WriteLn(SafeDivides(0, 10));
  WriteLn(True or ProbeSideEffect);
  WriteLn(ProbeCount);
end.
