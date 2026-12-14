def make_node(label, items):
    return struct(label = label, items = items)

LEFT = make_node("a", [1, 2])
RIGHT = make_node("a", [1, 2])
OTHER = make_node("a", [1, 3])

print(LEFT == RIGHT, LEFT == OTHER)  # True False
