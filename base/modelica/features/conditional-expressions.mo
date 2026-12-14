model TemperatureTier
  parameter Real temp = 22.0;
  final parameter String tier =
    if temp >= 30.0 then "hot"
    elseif temp >= 15.0 then "mild"
    else "cold";
end TemperatureTier;
