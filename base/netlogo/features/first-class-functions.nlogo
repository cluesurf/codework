to-report apply-pipeline
  let add-one [ x -> x + 1 ]
  let square [ x -> x * x ]
  let ops (list add-one square)
  let value 3
  foreach ops [ fn -> set value (runresult fn value) ]
  report value
end
