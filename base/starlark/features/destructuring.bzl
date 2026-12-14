def make_point(x, y):
    return (x, y)

def unpack_demo():
    (x, y), (name, score) = (make_point(3, 4), ("Ada", 42))
    return (x, y, name, score)

print(unpack_demo())  # (3, 4, "Ada", 42)
