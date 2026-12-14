class Serializer (α : Type) where
  serialize : α → String

instance : Serializer Int where
  serialize n := toString n

instance : Serializer String where
  serialize s := s!"\"{s}\""

def encode [Serializer α] (value : α) : String :=
  Serializer.serialize value

def encodedInt : String := encode (42 : Int)
def encodedText : String := encode "ok"
