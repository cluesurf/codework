module UnitType (recordPing, verifyUnit) where

recordPing :: ()
recordPing = ()

verifyUnit :: Bool
verifyUnit =
  let done = recordPing
   in done == ()

main :: IO ()
main = print verifyUnit
