{-@ LIQUID "--reflection" @-}
{-@ LIQUID "--ple" @-}

module Test where

import Code

{-@ reflect sample @-}
sample :: IntList
sample = Cons 1 (Cons 4 (Cons 7 Nil))

{-@ verifyInsertSorted :: { isSorted (insertSorted 5 sample) } @-}
verifyInsertSorted :: ()
verifyInsertSorted = insertPreservesSorted 5 sample

{-@ verifyInsertMember :: { member 5 (insertSorted 5 sample) && member 4 (insertSorted 5 sample) } @-}
verifyInsertMember :: ()
verifyInsertMember =
  case insertMembership 5 5 sample of
    () -> insertMembership 5 4 sample

main :: IO ()
main =
  let updated = insertSorted 5 sample
      expected = Cons 1 (Cons 4 (Cons 5 (Cons 7 Nil)))
   in if isSorted updated && updated == expected && member 5 updated
        then putStrLn "pass"
        else error "verification failed"
