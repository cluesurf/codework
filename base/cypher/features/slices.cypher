WITH [10, 20, 30, 40, 50] AS elements
WITH elements[1..4] AS middleSlice
RETURN middleSlice,
       reduce(acc = 0, x IN middleSlice | acc + x) AS sliceSum;
