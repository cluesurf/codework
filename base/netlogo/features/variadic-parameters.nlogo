to-report demo-sum-all
  let sum-all [ [values ...] -> sum values ]
  report (runresult sum-all 1 2 3 4)
end
