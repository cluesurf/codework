begin
  integer procedure firstEven(nums, len);
    value len; integer len; integer array nums;
  begin
    integer i;
    firstEven := -1;
    for i := 1 step 1 until len do
      if nums[i] - (nums[i] ÷ 2) * 2 = 0 then
      begin
        firstEven := nums[i];
        go to done
      end;
  done:
  end;
  integer array data[1:4];
  data[1] := 3; data[2] := 7; data[3] := 8; data[4] := 10;
  outinteger(1, firstEven(data, 4))
end
