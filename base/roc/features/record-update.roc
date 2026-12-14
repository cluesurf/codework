module [Profile, promote]

Profile : { name : Str, role : Str, active : Bool }

promote : Profile -> Profile
promote = |profile|
    { profile & role: "admin" }

original : Profile
original = { name: "Ada", role: "member", active: Bool.true }

promoted : Profile
promoted = promote(original)

expect promoted == { name: "Ada", role: "admin", active: Bool.true }
expect original.role == "member"
