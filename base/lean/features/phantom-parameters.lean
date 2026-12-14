structure UserTag
structure OrderTag

structure TaggedId (Tag : Type) where
  value : Nat

def findUser (id : TaggedId UserTag) : String :=
  s!"user#{id.value}"

def userId : TaggedId UserTag := { value := 7 }
def orderId : TaggedId OrderTag := { value := 7 }

def userLabel : String := findUser userId
-- `findUser orderId` fails at compile time: expected `TaggedId UserTag`, got `TaggedId OrderTag`.
