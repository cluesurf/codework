{-# LANGUAGE GADTs #-}
{-# LANGUAGE LinearTypes #-}

module MoveSemantics (OwnedText, fromString, consume, moveOnce, sampleLength) where

data OwnedText where
  OwnedText :: String -> OwnedText

fromString :: String -> OwnedText
fromString = OwnedText

consume :: OwnedText %1 -> Int
consume (OwnedText text) = length text

moveOnce :: OwnedText %1 -> Int
moveOnce ownedText = consume ownedText

-- Reading ownedText again after moving into consume fails typechecking:
-- useAfterMove ownedText = consume ownedText + consume ownedText

sampleLength :: Int
sampleLength = moveOnce (fromString "hello")
