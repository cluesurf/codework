to-report halvings [ n ]
  let steps 0
  while [ n > 1 ] [
    set n floor (n / 2)
    set steps steps + 1
  ]
  report steps
end
