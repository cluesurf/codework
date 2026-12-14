namespace EarlyReturnDemo;

method FirstEven(nums: array of Integer): Integer;
begin
  for each n in nums do
    if n mod 2 = 0 then
      exit n;
  exit -1;
end;

end.
