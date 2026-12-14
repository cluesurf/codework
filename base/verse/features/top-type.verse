DescribeAny(Value : any) : string =
    if (Num := int[Value]):
        "{Num}"
    else if (Text := string[Value]):
        Text
    else if (Flag := logic[Value]):
        if (Flag?) then "true" else "false"
    else:
        "other"

RunTopType() : tuple(string, string, string) =
    (DescribeAny(42), DescribeAny("ok"), DescribeAny(true))
