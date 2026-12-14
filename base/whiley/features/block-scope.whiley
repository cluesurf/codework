function shadowInBlock() -> (int innerTotal, int outerTotal):
    int total = 10
    int innerTotal = 0
    if true:
        int inner = 25
        innerTotal = inner
    return innerTotal, total

public export method test():
    int a, int b = shadowInBlock()
    assume a == 25 && b == 10
