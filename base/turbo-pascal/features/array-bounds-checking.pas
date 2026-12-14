{$R+}
program ArrayBoundsChecking;
type
  TNums = array[0..2] of Integer;

function ReadAt(const nums: TNums; idx: Integer): Integer;
begin
  ReadAt := nums[idx];
end;

const
  Nums: TNums = (10, 20, 30);
begin
  WriteLn(ReadAt(Nums, 2)); { 30 }
  WriteLn(ReadAt(Nums, 5)); { Runtime Error 201: Range check error }
end.
