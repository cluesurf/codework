module LetPolymorphism (pairIdentity) where

pairIdentity :: (Int, String)
pairIdentity =
  let identity x = x
   in (identity 42, identity "ok")

main :: IO ()
main = print pairIdentity
