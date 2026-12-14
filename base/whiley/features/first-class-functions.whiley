type IntOp is function(int)->(int)

function addOne(int x) -> (int): return x + 1
function square(int x) -> (int): return x * x

function runPipeline(int start) -> (int):
    IntOp[] ops = [&addOne, &square]
    int value = start
    int i = 0
    while i < |ops| where i >= 0:
        IntOp op = ops[i]
        value = op(value)
        i = i + 1
    return value

public export method test():
    assume runPipeline(3) == 16
