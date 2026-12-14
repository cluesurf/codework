{$mode objfpc}{$H+}
program EarlyReturn;

function FirstEven(const Numbers: array of Integer): Integer;
var
  Index: Integer;
begin
  for Index := Low(Numbers) to High(Numbers) do
    if (Numbers[Index] mod 2) = 0 then
      Exit(Numbers[Index]);
  Result := -1;
end;

begin
  WriteLn(FirstEven([1, 3, 8, 10]));
  WriteLn(FirstEven([1, 3, 5]));
end.
