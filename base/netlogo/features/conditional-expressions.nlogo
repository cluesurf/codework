to-report classify-temp [ temp ]
  let tier (ifelse-value
    temp >= 30 [ "hot" ]
    temp >= 15 [ "mild" ]
    [ "cold" ])
  report tier
end
