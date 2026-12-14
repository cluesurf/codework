# Newlines terminate statements; semicolons are optional statement separators.
def sumPair(first as int, second as int) as int:
    left = first + 1
    right = second + 1
    return left + right

def sumPairInline(first as int, second as int) as int:
    left = first + 1; right = second + 1
    return left + right

print(sumPair(3, 4))        # 9
print(sumPair(0, 0))        # 2
print(sumPairInline(3, 4))  # 9
