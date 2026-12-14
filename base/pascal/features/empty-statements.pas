{$mode objfpc}{$H+}
program EmptyStatements;

function SumNonZero(const Items: array of Integer): Integer;
var
  Index: Integer;
begin
  Result := 0;
  for Index := Low(Items) to High(Items) do
  begin
    case Items[Index] of
      0: ;
    else
      Inc(Result, Items[Index]);
    end;
  end;
end;

begin
  WriteLn(SumNonZero([0, 4, 0, 6]));
  WriteLn(SumNonZero([0, 0]));
end.
