module LetPolymorphism (pairIdentity) where

pairIdentity :: (Int, String)
pairIdentity =
  let identity value = value
   in (identity 42, identity "ok")

main :: IO ()
main = print pairIdentity
