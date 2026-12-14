def split(items):
    head, *tail = items
    return (head, tail)


print(split([10, 20, 30, 40]))
print(split([7]))
