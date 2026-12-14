module RecordUpdate

record Profile where
  constructor MkProfile
  name : String
  role : String
  active : Bool

original : Profile
original = MkProfile "Ada" "member" True

promoted : Profile
promoted = { role := "admin" } original

rolesCheck : (String, String)
rolesCheck = (promoted.role, original.role)
