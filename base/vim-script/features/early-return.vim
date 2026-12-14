vim9script

def FirstEven(nums: list<number>): number
    for n in nums
        if n % 2 == 0
            return n
        endif
    endfor
    return -1
enddef

echo FirstEven([3, 7, 8, 10])
