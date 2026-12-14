{-# LANGUAGE DeriveGeneric, FlexibleContexts, FlexibleInstances #-}
{-# LANGUAGE ScopedTypeVariables, TypeApplications, TypeOperators #-}
module CompileTimeReflection (User (..), fieldNames) where

import Data.Proxy (Proxy (..))
import GHC.Generics
import Prelude hiding (id)

data User = User { id :: Int, name :: String } deriving (Generic, Show)

class GFieldNames f where
  gFieldNames :: Proxy f -> [String]

instance GFieldNames f => GFieldNames (D1 c f) where gFieldNames _ = gFieldNames (Proxy @f)
instance GFieldNames f => GFieldNames (C1 c f) where gFieldNames _ = gFieldNames (Proxy @f)
instance (GFieldNames a, GFieldNames b) => GFieldNames (a :*: b) where
  gFieldNames _ = gFieldNames (Proxy @a) ++ gFieldNames (Proxy @b)
instance Selector s => GFieldNames (S1 s f) where
  gFieldNames _ = [selName (undefined :: S1 s f ())]

fieldNames :: forall a. (Generic a, GFieldNames (Rep a)) => Proxy a -> [String]
fieldNames _ = gFieldNames (Proxy @(Rep a))

main :: IO ()
main = let names = fieldNames (Proxy @User) in print (names, length names)
