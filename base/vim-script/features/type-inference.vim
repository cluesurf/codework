vim9script

def SumDoubled(): number
    var nums = [1, 2, 3]
    var total = 0
    for n in nums
        total += n * 2
    endfor
    return total
enddef

echo SumDoubled()
