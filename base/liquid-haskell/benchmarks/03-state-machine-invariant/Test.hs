{-@ LIQUID "--reflection" @-}
{-@ LIQUID "--ple" @-}

module Test where

import Code

{-@ reflect sampleTrace @-}
sampleTrace :: ActionList
sampleTrace =
  Act RequestOne
    (Act EnterOne
      (Act RequestTwo
        (Act LeaveOne
          (Act EnterTwo End))))

{-@ verifyTraceMutex :: { mutualExclusion (runTrace initialState sampleTrace) } @-}
verifyTraceMutex :: ()
verifyTraceMutex = reachableMutualExclusion sampleTrace

main :: IO ()
main =
  let finalState = runTrace initialState sampleTrace
      expected = ProtocolState Idle Critical Second
   in if finalState == expected && mutualExclusion finalState
        then putStrLn "pass"
        else error "verification failed"
