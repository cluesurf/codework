let applyTwice fn value = fn (fn value)

let result = applyTwice (fun x -> x + 3) 4
printfn "%d" result
