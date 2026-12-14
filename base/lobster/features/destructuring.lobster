// Unpack a struct and a two-value result into local bindings
struct Point:
    x: int
    y: int

def make_record():
    return "Ada", 42

let origin = Point { 3, 4 }
let x, y = origin
let name, score = make_record()

assert x == 3 and y == 4 and name == "Ada" and score == 42
print(name + ": " + string(x + y + score))
