type Profile =
    { Name: string
      Role: string
      Active: bool }

let original = { Name = "Ada"; Role = "member"; Active = true }
let promoted = { original with Role = "admin" }

printfn "%A" promoted
printfn "original.Role=%s" original.Role
