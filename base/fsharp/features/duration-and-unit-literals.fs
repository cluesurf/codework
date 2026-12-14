[<Measure>] type s
[<Measure>] type ms

let minutes (value: int) : int<s> = value * 60<s>
let toMillis (duration: int<s>) : int<ms> = duration * 1000<ms/s>

let timeout = minutes 2 + 30<s>

printfn "%d" (int (toMillis timeout))
printfn "%d" (int timeout)
