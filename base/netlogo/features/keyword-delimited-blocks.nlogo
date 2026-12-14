to-report classify-sign [ n ]
  (ifelse
    n > 0 [ report "positive" ]
    n < 0 [ report "negative" ]
    [ report "zero" ])
end
