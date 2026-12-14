to-report sum-of-squares
  let total 0
  foreach (range 1 6 1) [ i ->
    set total total + (i * i)
  ]
  report total
end
