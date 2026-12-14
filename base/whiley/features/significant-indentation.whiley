type string is int[]

function classifySign(int n) -> (string r):
    if n > 0:
        return "positive"
    else if n == 0:
        return "zero"
    else:
        return "negative"

public export method test():
    assume classifySign(7) == "positive"
    assume classifySign(0) == "zero"
    assume classifySign(-3) == "negative"
