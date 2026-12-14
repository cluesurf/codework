begin
  integer temp, tier;
  temp := 22;
  tier := if temp >= 30 then 3 else if temp >= 15 then 2 else 1;
  if tier = 3 then outstring(1, "hot")
  else if tier = 2 then outstring(1, "mild")
  else outstring(1, "cold")
end
