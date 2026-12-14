import System.Collections.Generic

def fibonacci() as IEnumerable[of int]:
    current = 0
    nextValue = 1
    while true:
        yield current
        current, nextValue = nextValue, current + nextValue

def take[of T](count as int, source as IEnumerable[of T]) as List[of T]:
    result = List[of T]()
    for value in source:
        if result.Count >= count:
            break
        result.Add(value)
    return result

firstSix = take[of int](6, fibonacci())
print(join(firstSix, ", "))  # 0, 1, 1, 2, 3, 5
