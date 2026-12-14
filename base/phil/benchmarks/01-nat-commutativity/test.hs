{-# LANGUAGE DataKinds #-}
{-# LANGUAGE GADTs #-}
{-# LANGUAGE TypeOperators #-}

module Main (main) where

import Code
  ( Add
  , SUnary (..)
  , Unary (..)
  , addCommutativity
  , addUnary
  , addZeroLeft
  , addZeroRight
  , toInt
  )
import Data.Type.Equality ((:~:) (Refl))

two :: SUnary ('Succ ('Succ 'Zero))
two = SSucc (SSucc SZero)

three :: SUnary ('Succ ('Succ ('Succ 'Zero)))
three = SSucc (SSucc (SSucc SZero))

verifyZeroLeft :: Add 'Zero ('Succ ('Succ ('Succ 'Zero))) :~: 'Succ ('Succ ('Succ 'Zero))
verifyZeroLeft = addZeroLeft three

verifyZeroRight :: Add ('Succ ('Succ ('Succ 'Zero))) 'Zero :~: 'Succ ('Succ ('Succ 'Zero))
verifyZeroRight = addZeroRight three

verifyCommutativity
  :: Add ('Succ ('Succ 'Zero)) ('Succ ('Succ ('Succ 'Zero)))
     :~: Add ('Succ ('Succ ('Succ 'Zero))) ('Succ ('Succ 'Zero))
verifyCommutativity = addCommutativity two three

main :: IO ()
main = do
  let Refl = verifyZeroLeft
      Refl = verifyZeroRight
      Refl = verifyCommutativity
      a = Succ (Succ Zero)
      b = Succ (Succ (Succ Zero))
  if addUnary a b == addUnary b a && addUnary b Zero == b && toInt (addUnary a b) == 5
    then putStrLn "nat_commutativity verified"
    else fail "nat_commutativity verification failed"
