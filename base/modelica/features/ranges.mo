function sumEvenRange
  output Integer total;
algorithm
  // Range 2:2:10 produces {2, 4, 6, 8, 10} -> 30
  total := 0;
  for n in 2:2:10 loop
    total := total + n;
  end for;
end sumEvenRange;
