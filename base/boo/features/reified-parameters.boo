import System.Collections.Generic

def filterByType[of T](items as (object)) as List[of T]:
    matches = List[of T]()
    for item in items:
        if item isa T:
            matches.Add(cast(T, item))
    return matches

mixed as (object) = (1, "red", 2, "blue")
print(join(filterByType[of string](mixed), ", "))  # red, blue
print(join(filterByType[of int](mixed), ", "))     # 1, 2
