program EarlyReturn;

{$APPTYPE CONSOLE}

function FirstEven(const Numbers: array of Integer): Integer;
var
  Number: Integer;
begin
  for Number in Numbers do
    if Number mod 2 = 0 then
      Exit(Number);
  Result := -1;
end;

begin
  WriteLn(FirstEven([1, 3, 8, 10]));
  WriteLn(FirstEven([1, 3, 5]));
end.
