// Value semantics ensure slices cannot alias or dangle after mutation
function sumSlice(int[] items) -> (int):
    int total = 0
    int i = 0
    while i < |items| where i >= 0:
        total = total + items[i]
        i = i + 1
    return total

public export method test():
    int[] owned = [10, 20, 30]
    int s = sumSlice(owned)
    owned[0] = 99
    assume s == 60 && owned[0] == 99
