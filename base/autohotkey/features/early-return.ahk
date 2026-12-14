#Requires AutoHotkey v2.0

FirstEven(nums) {
    for n in nums {
        if Mod(n, 2) = 0 {
            return n
        }
    }
    return -1
}

match := FirstEven([3, 7, 8, 10]) ; 8
none := FirstEven([1, 3, 5])      ; -1
