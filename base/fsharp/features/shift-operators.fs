let leftShift = 3 <<< 2
let arithmeticRight = -16 >>> 2
let logicalRight = int (uint32 -16 >>> 2)

printfn "3 <<< 2 = %d" leftShift
printfn "-16 >>> 2 = %d" arithmeticRight
printfn "unsigned -16 >>> 2 = %d" logicalRight
