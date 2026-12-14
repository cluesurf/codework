structure User where
  name : String
  deriving BEq, Repr

def sameUser : Bool :=
  User.mk "Ada" == User.mk "Ada"

def debugText : String :=
  reprStr (User.mk "Ada")
