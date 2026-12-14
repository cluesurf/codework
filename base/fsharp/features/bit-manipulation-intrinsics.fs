open System.Numerics

let inspectBits (value: uint32) =
    let popcount = BitOperations.PopCount(value)
    let leadingZeros = BitOperations.LeadingZeroCount(value)
    let rotated = BitOperations.RotateLeft(value, 4)
    (popcount, leadingZeros, rotated)

let popcount, leadingZeros, rotated = inspectBits 0x000000F5u
printfn "popcount=%d leadingZeros=%d rotateLeft4=0x%08X" popcount leadingZeros rotated
