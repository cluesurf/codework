{-# LANGUAGE OverloadedStrings #-}

module ExtensibleLiteralsThroughTraits (Email (..), contact) where

import Data.String (IsString (..))

newtype Email = Email { raw :: String }
  deriving (Eq, Show)

instance IsString Email where
  fromString = Email

contact :: Email
contact = "ada@example.org"

main :: IO ()
main = do
  putStrLn (raw contact)
  print contact
