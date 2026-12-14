import System

def sumSlice(items as (int)) as int:
    # Built-in slice notation selects elements at indices 1..3.
    middle = items[1:4]
    total = 0
    for value in middle:
        total += value
    return total

def sumZeroCopy(items as (int)) as int:
    # ArraySegment borrows the same contiguous range without copying.
    segment = ArraySegment[of int](items, 1, 3)
    total = 0
    for index in range(segment.Offset, segment.Offset + segment.Count):
        total += segment.Array[index]
    return total

values = (10, 20, 30, 40, 50)
print(sumSlice(values))     # 90
print(sumZeroCopy(values))  # 90
