{-# LANGUAGE DataKinds #-}
{-# LANGUAGE KindSignatures #-}

module EffectAnnotations (Effect (..), Eff (..), divideSafe, addExact, samples) where

data Effect = RaisesDivZero

newtype Eff (effects :: [Effect]) a = Eff { runEff :: Either String a }
  deriving (Eq, Show)

divideSafe :: Int -> Int -> Eff '[ 'RaisesDivZero ] Int
divideSafe _ 0 = Eff (Left "division by zero")
divideSafe a b = Eff (Right (a `div` b))

addExact :: Int -> Int -> Eff '[] Int
addExact a b = Eff (Right (a + b))

samples :: (Either String Int, Either String Int)
samples = (runEff (divideSafe 10 2), runEff (addExact 3 4))
-- Calling divideSafe inside an Eff '[] signature is rejected statically.
