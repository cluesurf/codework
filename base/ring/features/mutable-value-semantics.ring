func swapAndScale(left, right, factor)
    if object2pointer(left) = object2pointer(right)
        raise("overlapping mutable alias rejected")
    ok
    temp = left[1]
    left[1] = right[1] * factor
    right[1] = temp * factor

a = [2]
b = [5]
swapAndScale(a, b, 3)
see a[1] + nl
see b[1] + nl
