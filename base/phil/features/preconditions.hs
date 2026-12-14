module Preconditions (NonZero, requireNonZero, safeDiv, guardedDiv, samples) where

-- Export NonZero without its constructor so callers must prove b /= 0 first.
newtype NonZero = NonZero Int
  deriving (Eq, Show)

requireNonZero :: Int -> Maybe NonZero
requireNonZero 0 = Nothing
requireNonZero n = Just (NonZero n)

safeDiv :: Int -> NonZero -> Int
safeDiv a (NonZero b) = a `div` b

guardedDiv :: Int -> Int -> Maybe Int
guardedDiv a b = fmap (safeDiv a) (requireNonZero b)

samples :: (Maybe Int, Maybe Int)
samples = (guardedDiv 10 2, guardedDiv 10 0)
