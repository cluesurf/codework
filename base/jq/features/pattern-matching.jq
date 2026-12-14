def classifyScore:
  if . == 100 then "perfect"
  elif . >= 80 and . <= 99 then "strong"
  elif . >= 60 and . <= 79 then "passing"
  else "retry"
  end;

[100, 88, 65, 42] | map(classifyScore)
