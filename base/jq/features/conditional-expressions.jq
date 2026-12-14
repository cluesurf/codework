def classifyTemp($temp):
  (if $temp >= 30 then "hot"
   elif $temp >= 15 then "mild"
   else "cold"
   end) as $tier
  | $tier;

[34, 20, 8] | map(classifyTemp(.))
