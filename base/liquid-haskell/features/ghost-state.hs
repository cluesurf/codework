{-@ LIQUID "--reflection" @-}
{-@ LIQUID "--ple" @-}

module GhostState (BoundedStack (..), push, topItem) where

data BoundedStack = EmptyStack | PushStack Int BoundedStack
  deriving (Eq, Show)

{-@ measure stackSize :: BoundedStack -> Int
    stackSize EmptyStack      = 0
    stackSize (PushStack _ s) = 1 + stackSize s
  @-}

{-@ measure history :: BoundedStack -> [Int]
    history EmptyStack      = []
    history (PushStack x s) = x : history s
  @-}

{-@ measure lastPushed :: [Int] -> Int
    lastPushed (x : _) = x
  @-}

{-@ push :: x:Int -> s:{ v:BoundedStack | stackSize v < 100 }
         -> { r:BoundedStack | stackSize r == stackSize s + 1 && lastPushed (history r) == x } @-}
push :: Int -> BoundedStack -> BoundedStack
push = PushStack

{-@ topItem :: s:{ v:BoundedStack | stackSize v > 0 } -> { v:Int | v == lastPushed (history s) } @-}
topItem :: BoundedStack -> Int
topItem (PushStack x _) = x

-- history exists only in Liquid Haskell measures and compiles away completely:
-- returning history from compiled Haskell fails as an unbound identifier.

main :: IO ()
main = print (topItem (push 10 EmptyStack))
