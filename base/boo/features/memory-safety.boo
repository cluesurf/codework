// Bounds-checked read-only view before mutating the owned list
import System.Collections.Generic

def sumSlice(view as IList[of int]) as int:
    total = 0
    for item in view:
        total += item
    return total

items = List[of int]((2, 4, 6))
total = sumSlice(items.AsReadOnly())
items.Add(8)
print("sum=$(total) len=$(items.Count)")
