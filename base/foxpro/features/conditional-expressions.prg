LOCAL temp, tier
temp = 22
tier = ICASE(temp >= 30, "hot", temp >= 15, "mild", "cold")
? tier  && "mild"
