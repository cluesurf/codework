module PhantomParameters

data UserTag : Type where
data OrderTag : Type where

record TaggedId (0 tag : Type) where
  constructor MkTaggedId
  value : Int

findUser : TaggedId UserTag -> String
findUser (MkTaggedId idNum) = "user#" ++ show idNum

userId : TaggedId UserTag
userId = MkTaggedId 7

foundUser : String
foundUser = findUser userId

-- Passing `the (TaggedId OrderTag) (MkTaggedId 7)` to findUser fails at compile time.
