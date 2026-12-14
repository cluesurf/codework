function absVal(int x) -> (int r)
ensures r >= 0 && (r == x || r == -x):
    if x >= 0:
        return x
    else:
        return -x

public export method test():
    assume absVal(-7) == 7
    assume absVal(4) == 4
