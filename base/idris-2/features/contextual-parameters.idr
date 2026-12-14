module ContextualParameters

interface Serializer a where
  serialize : a -> String

Serializer Int where
  serialize = show

Serializer String where
  serialize text = "\"" ++ text ++ "\""

encode : {auto _ : Serializer a} -> a -> String
encode value = serialize value

encodedInt : String
encodedInt = encode (the Int 42)

encodedText : String
encodedText = encode "ok"
