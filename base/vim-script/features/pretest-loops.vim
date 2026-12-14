vim9script

def Halvings(n: number): number
    var current = n
    var count = 0
    while current > 1
        current = current / 2
        count += 1
    endwhile
    return count
enddef

echo [Halvings(1), Halvings(16)]
