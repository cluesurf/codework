begin
  integer procedure sumNonZero(items, len);
    value len; integer len; integer array items;
  begin
    integer i, total;
    total := 0;
    for i := 1 step 1 until len do
      if items[i] = 0 then
        comment empty statement in zero-item branch ;
      else
        total := total + items[i];
    sumNonZero := total
  end;
  integer array data[1:4];
  data[1] := 3; data[2] := 0; data[3] := 5; data[4] := 0;
  outinteger(1, sumNonZero(data, 4))
end
