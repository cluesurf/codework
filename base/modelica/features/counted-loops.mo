function sumOfSquares
  output Integer total;
algorithm
  total := 0;
  for i in 1:1:5 loop
    total := total + i * i;
  end for;
end sumOfSquares;
