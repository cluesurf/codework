{-# LANGUAGE DataKinds #-}
{-# LANGUAGE FlexibleContexts #-}
{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE TypeApplications #-}

module StructuralCompatibility (Product (..), printLabel, teaLabel) where

import GHC.Records (HasField (getField))

data Product = Product
  { label :: String
  , price :: Int
  } deriving (Eq, Show)

printLabel :: HasField "label" r String => r -> String
printLabel item = "Label is " ++ getField @"label" item

teaLabel :: String
teaLabel = printLabel (Product "Tea" 5)
