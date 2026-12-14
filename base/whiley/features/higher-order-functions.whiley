type UnaryInt is function(int)->(int)

function applyTwice(UnaryInt fn, int value) -> (int):
    return fn(fn(value))

public export method test():
    int result = applyTwice(&(int x -> x + 3), 4)
    assume result == 10
