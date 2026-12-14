comment Evaluate a conditional expression directly into a binding;
vars temp tier;
22 -> temp;
if temp >= 30 then
  'hot'
elseif temp >= 15 then
  'mild'
else
  'cold'
close -> tier;
tier =>
