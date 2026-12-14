program VariableAssignment;

{$APPTYPE CONSOLE}

function FinalScore: Integer;
var
  Score: Integer;
begin
  Score := 10;
  Score := Score + 15;
  Score := 40;
  Result := Score;
end;

begin
  WriteLn(FinalScore);
end.
