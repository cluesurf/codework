module ZeroSizedTypes (Verified (..), Token (..), verifyToken) where

import Foreign.Storable (Storable (..))

data Verified = Verified

instance Storable Verified where
  sizeOf _ = 0
  alignment _ = 1
  peek _ = pure Verified
  poke _ _ = pure ()

newtype Token tag = Token Int
  deriving (Eq, Show)

verifyToken :: Token Verified -> Int
verifyToken (Token value) = value

main :: IO ()
main = do
  print (sizeOf Verified)
  print (verifyToken (Token 7 :: Token Verified))
