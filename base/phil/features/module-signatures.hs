module Counter
  ( Counter
  , zero
  , inc
  , value
  ) where

-- Export list acts as CounterSig, exposing Counter, zero, inc, and value
-- while keeping internal helper reset hidden from callers.
newtype Counter = Counter Int
  deriving (Eq, Show)

zero :: Counter
zero = Counter 0

inc :: Counter -> Counter
inc (Counter n) = Counter (n + 1)

value :: Counter -> Int
value (Counter n) = n

reset :: Counter -> Counter
reset _ = Counter 0
