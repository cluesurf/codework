def is_weekend:
  if IN("Sat"; "Sun") then true else false end;

["Fri", "Sat", "Sun", "Mon"] | map(is_weekend)
