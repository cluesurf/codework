define function temperature-tier (temp :: <integer>) => (tier :: <string>)
  let tier = if (temp >= 30)
               "hot"
             elseif (temp >= 15)
               "mild"
             else
               "cold"
             end if;
  tier
end function;

temperature-tier(22); // "mild"
