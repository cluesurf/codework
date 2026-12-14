// Functions resolve free variables from their lexical definition scope
let base = 10

def add_base(x: int) -> int:
    return x + base

def caller() -> int:
    let base = 100
    return add_base(5)

assert caller() == 15
print(caller())
