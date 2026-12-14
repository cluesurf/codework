let pair = (2, 5)
let (x, y) = pair

// Refutable patterns in `let` trigger incomplete-match warning FS0025:
// let opt = Some 10
// let (Some value) = opt // warning FS0025: incomplete pattern matches

printfn "x=%d y=%d" x y
