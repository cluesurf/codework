#version 3.7;
#declare Temp = 22;
#declare Tier = #if (Temp >= 30) "hot" #elseif (Temp >= 15) "mild" #else "cold" #end;
#debug concat(Tier, "\n")
