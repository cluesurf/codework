module BlockScope (blockScopeDemo) where

blockScopeDemo :: (Int, Int)
blockScopeDemo =
  let total = 10
      innerTotal =
        let total = 25
         in total
   in (innerTotal, total)

main :: IO ()
main = print blockScopeDemo
