-- Right-biased update (//) derives a new record without mutating the original.
let Profile = { name : Text, role : Text, active : Bool }

let original
    : Profile
    = { name = "Ada", role = "member", active = True }

let promoted
    : Profile
    = original // { role = "admin" }

let _ = assert : promoted === { name = "Ada", role = "admin", active = True }

let _ = assert : original.role === "member"

in  { original, promoted }
