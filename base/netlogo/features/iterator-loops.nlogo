to-report sum-word-lengths
  let words ["ant" "bear" "cat"]
  let total 0
  foreach words [ word-item ->
    set total total + length word-item
  ]
  report total
end
