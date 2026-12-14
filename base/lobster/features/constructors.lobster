// Validating constructor computes derived fields on creation
class Rectangle:
    width: int
    height: int
    area: int

def make_rectangle(width: int, height: int) -> Rectangle:
    assert width > 0 and height > 0
    return Rectangle { width, height, width * height }

let rect = make_rectangle(3, 6)
assert rect.area == 18
// make_rectangle(-1, 4)  // fails assertion for non-positive dimensions
print(rect.area)
