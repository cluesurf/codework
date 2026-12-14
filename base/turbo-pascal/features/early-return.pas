program EarlyReturn;

function FirstEven(const nums: array of Integer): Integer;
var
  i: Integer;
begin
  FirstEven := -1;
  for i := Low(nums) to High(nums) do
    if (nums[i] mod 2) = 0 then
    begin
      FirstEven := nums[i];
      Exit;
    end;
end;

const
  Sample: array[0..3] of Integer = (3, 7, 8, 12);
begin
  WriteLn(FirstEven(Sample)); { 8 }
end.
