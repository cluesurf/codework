function sumAndUpdate
  output Real sliceSum;
  output Real owned[4];
protected
  Real values[4] = {10.0, 20.0, 30.0, 40.0};
algorithm
  // Statically bounded array slice read with value semantics and no GC
  sliceSum := sum(values[1:3]);
  values[4] := sliceSum;
  owned := values;
end sumAndUpdate;
