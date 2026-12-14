function sumPositive(int[] items) -> (int):
    int total = 0
    int i = 0
    while i < |items| where i >= 0:
        int item = items[i]
        i = i + 1
        if item < 0:
            continue
        total = total + item
    return total

public export method test():
    assume sumPositive([3, -1, 4, -2, 5]) == 12
