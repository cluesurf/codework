FindCity(Code : string) : ?string =
    if (Code = "BKY"):
        option{"Berkeley"}
    else:
        false

CityOrUnknown(Code : string) : string =
    if (City := FindCity(Code)?):
        City
    else:
        "unknown"

RunNullSafety() : tuple(string, string) =
    (CityOrUnknown("BKY"), CityOrUnknown("ZZZ"))
