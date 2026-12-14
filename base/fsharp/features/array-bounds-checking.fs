open System

let readAt (nums: int[]) index = nums[index]
let nums = [| 10; 20; 30 |]

printfn "%d" (readAt nums 2)
try
    printfn "%d" (readAt nums 5)
with :? IndexOutOfRangeException ->
    printfn "bounds error"
