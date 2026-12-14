module PhantomParameters where

open import Data.Nat using (ℕ)
open import Data.Nat.Show using (show)
open import Data.String using (String; _++_)

data UserTag : Set where
data OrderTag : Set where

record TaggedId (Tag : Set) : Set where
  constructor mkTaggedId
  field
    value : ℕ

findUser : TaggedId UserTag → String
findUser id = "user#" ++ show (TaggedId.value id)

userId : TaggedId UserTag
userId = mkTaggedId 7

found : String
found = findUser userId
-- Passing `mkTaggedId {OrderTag} 7` to `findUser` fails at compile time.
