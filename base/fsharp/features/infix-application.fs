let divides a b = b % a = 0
let (|?) a b = divides a b

printfn "%b" (3 |? 12)
printfn "%b" (5 |? 12)
