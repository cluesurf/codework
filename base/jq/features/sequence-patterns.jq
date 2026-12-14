def ends_sum:
  if length == 0 then 0
  elif length == 1 then . as [$only] | $only
  else [.[0], .[-1]] as [$first, $last] | $first + $last
  end;

[[10, 20, 30, 40], [7], []] | map(ends_sum)
