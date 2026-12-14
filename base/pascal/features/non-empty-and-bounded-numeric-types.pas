{$mode objfpc}{$H+}{$R+}
program BoundedNumericTypes;

type
  TPercentage = 0..100;

function ScaleScore(Percent: TPercentage): Integer;
begin
  Result := Percent;
end;

var
  Score: TPercentage;
begin
  Score := 75;
  WriteLn(ScaleScore(Score));
  // ScaleScore(120); // Range check error: outside 0..100
end.
