function safeDiv(int a, int b) -> (int)
requires b != 0:
    return a / b

function guardedDiv(int a, int b) -> (int):
    if b != 0:
        return safeDiv(a, b)
    return 0

public export method test():
    assume guardedDiv(20, 4) == 5
    assume guardedDiv(20, 0) == 0
