def swapValues(ref left as int, ref right as int):
    previous = left
    left = right
    right = previous

alpha = 10
beta = 25
swapValues(alpha, beta)
print("alpha=$(alpha), beta=$(beta)")  # alpha=25, beta=10

first = -1
second = 4
swapValues(first, second)
print("first=$(first), second=$(second)")  # first=4, second=-1
