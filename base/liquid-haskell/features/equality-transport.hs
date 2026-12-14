{-@ LIQUID "--reflection" @-}
{-@ LIQUID "--ple" @-}

module EqualityTransport (transportVec, reflProof, addTwoOneProof) where

{-@ type VecN a N = { v:[a] | len v == N } @-}

{-@ transportVec
      :: n:Nat
      -> m:Nat
      -> { n == m }
      -> VecN Int n
      -> VecN Int m @-}
transportVec :: Int -> Int -> () -> [Int] -> [Int]
transportVec _ _ () xs = xs

{-@ reflProof :: n:Nat -> { n == n } @-}
reflProof :: Int -> ()
reflProof _ = ()

{-@ addTwoOneProof :: { 2 + 1 == 3 } @-}
addTwoOneProof :: ()
addTwoOneProof = ()

main :: IO ()
main = do
  print (transportVec (2 + 1) 3 addTwoOneProof [10, 20, 30])
  print (transportVec 3 3 (reflProof 3) [10, 20, 30])
