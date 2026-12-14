module NestedBlockComments where

import Clash.Prelude

activeValue :: Int
activeValue =
  {- outer block comment disabling older logic
     {- inner disabled expression: 10 + 20 -}
     still commented out until outer closes -}
  42
