structure Profile where
  name : String
  role : String
  active : Bool
  deriving Repr

def original : Profile :=
  { name := "Ada", role := "member", active := true }

def promoted : Profile :=
  { original with role := "admin" }

def roles : String × String :=
  (original.role, promoted.role)
