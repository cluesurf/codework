namespace ConditionalExprDemo;

method TemperatureTier(temp: Integer): String;
begin
  const tier := if temp >= 30 then 'hot'
                else if temp >= 15 then 'mild'
                else 'cold';
  exit tier;
end;

end.
