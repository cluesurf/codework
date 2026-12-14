program BoundedNumericTypes;

{$APPTYPE CONSOLE}
{$RANGECHECKS ON}

type
  TPercentage = 0..100;

function ScaleScore(Value: TPercentage): Integer;
begin
  Result := Value;
end;

begin
  WriteLn(ScaleScore(75));
  // ScaleScore(120); // Compile error: Constant expression violates subrange bounds
end.
