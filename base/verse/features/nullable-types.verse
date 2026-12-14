FindNick(Id : int) : ?string =
    if (Id = 1):
        option{"ada"}
    else:
        false

NickLength(Id : int) : int =
    if (Nick := FindNick(Id)?):
        Nick.Length
    else:
        0

RunNullableTypes() : tuple(int, int) =
    (NickLength(1), NickLength(9))
