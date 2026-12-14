module LetPolymorphism where

import Clash.Prelude

pairResult :: (Int, String)
pairResult =
  let ident x = x
  in (ident 42, ident "ok")
