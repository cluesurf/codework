def tail_pair(items):
    return (items[-1], items[-2])


pair = tail_pair([10, 20, 30, 40, 50])
assert pair == (50, 40)
print(pair)
