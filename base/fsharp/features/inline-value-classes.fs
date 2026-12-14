[<Struct>]
type UserId = UserId of raw: int

let isAdmin (UserId raw) = raw = 1

printfn "%b" (isAdmin (UserId 1))
// isAdmin 1 // compile error: expected UserId, got int
