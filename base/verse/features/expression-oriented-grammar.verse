Parity(N : int) : string =
    Label : string = if (Mod[N, 2] = 0) then "even" else "odd"
    Label

RunParity() : tuple(string, string) =
    (Parity(4), Parity(7))
