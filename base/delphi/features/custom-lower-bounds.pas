program CustomLowerBounds;

{$APPTYPE CONSOLE}

type
  TTempArray = array[-2..2] of Integer;

const
  Temps: TTempArray = (-10, -5, 0, 5, 10);

function SumExtremes: Integer;
begin
  Result := Temps[-2] + Temps[2];
end;

begin
  WriteLn(SumExtremes);
  WriteLn(Temps[-2]);
end.
