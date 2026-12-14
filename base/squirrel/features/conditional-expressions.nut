local temp = 22;
local tier = temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold");
print(tier + "\n");
