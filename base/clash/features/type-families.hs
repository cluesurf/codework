{-# LANGUAGE FlexibleInstances #-}
{-# LANGUAGE TypeFamilies #-}
module TypeFamilies where

import Clash.Prelude
import qualified Prelude as P

newtype IntArray = IntArray [Int]

class HasHead c where
  type ElementOf c
  headItem :: c -> ElementOf c

instance HasHead String where
  type ElementOf String = Char
  headItem = P.head

instance HasHead IntArray where
  type ElementOf IntArray = Int
  headItem (IntArray xs) = P.head xs

samples :: (Char, Int)
samples = (headItem ("hello" :: String), headItem (IntArray [9, 8]))
