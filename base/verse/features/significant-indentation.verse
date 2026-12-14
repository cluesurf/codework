ClassifySign(N : int) : string =
    if (N > 0):
        "positive"
    else if (N = 0):
        "zero"
    else:
        "negative"

RunClassifySign() : tuple(string, string, string) =
    (ClassifySign(5), ClassifySign(0), ClassifySign(-2))
