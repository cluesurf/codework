to-report first-even [ nums ]
  foreach nums [ x ->
    if x mod 2 = 0 [ report x ]
  ]
  report -1
end
