vim9script

def SumAll(...values: list<number>): number
    var total = 0
    for n in values
        total += n
    endfor
    return total
enddef

echo SumAll(1, 2, 3, 4)
