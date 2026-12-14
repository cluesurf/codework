structure Email where
  raw : String
  deriving Repr, BEq

instance : Coe String Email where
  coe value := { raw := value }

def contact : Email := "ada@example.org"
def addressText : String := contact.raw
