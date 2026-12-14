// Ring manages local scopes safely without manual pointers or free
func sumSlice(nums)
    total = 0
    for n in nums
        total += n
    next
    return total

values = [10, 20, 30]
firstSum = sumSlice(values)
add(values, 40)
see firstSum + nl
see sumSlice(values) + nl
