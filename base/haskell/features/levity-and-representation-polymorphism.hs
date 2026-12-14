{-# LANGUAGE DataKinds, FlexibleInstances, MagicHash, PolyKinds #-}
module LevityAndRepresentationPolymorphism (Pick (..)) where

import GHC.Exts (Int (..), Int#, RuntimeRep, TYPE)

class Pick (a :: TYPE (r :: RuntimeRep)) where
  pickFirst :: a -> a -> a

instance Pick String where
  pickFirst first _ = first

instance Pick Int# where
  pickFirst first _ = first

main :: IO ()
main = do
  putStrLn (pickFirst "left" "right")
  print (I# (pickFirst 10# 20#))
