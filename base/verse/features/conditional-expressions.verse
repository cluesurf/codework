Classify(Temp : int) : string =
    Tier : string = if (Temp >= 30):
        "hot"
    else if (Temp >= 15):
        "mild"
    else:
        "cold"
    Tier

RunClassify() : tuple(string, string, string) =
    (Classify(32), Classify(20), Classify(5))
