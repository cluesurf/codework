let addTenLocally amount =
    let mutable localAmount = amount
    localAmount <- localAmount + 10
    localAmount

let price = 50
let returned = addTenLocally price
printfn "returned=%d price=%d" returned price
