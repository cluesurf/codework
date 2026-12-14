{-@ LIQUID "--reflection" @-}
{-@ LIQUID "--ple" @-}

module Test where

import Code

{-@ reflect two @-}
two :: Unary
two = Succ (Succ Zero)

{-@ reflect three @-}
three :: Unary
three = Succ (Succ (Succ Zero))

{-@ verifyIdentity :: { addUnary three Zero == three } @-}
verifyIdentity :: ()
verifyIdentity = addZeroRight three

{-@ verifyCommutativity :: { addUnary two three == addUnary three two } @-}
verifyCommutativity :: ()
verifyCommutativity = addCommutativity two three

main :: IO ()
main =
  if addUnary two three == addUnary three two && addUnary three Zero == three
    then putStrLn "pass"
    else error "verification failed"
