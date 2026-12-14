-- Lint with HLint and GHC -Wall:
--   hlint official-static-linter.hs
--   ghc -Wall official-static-linter.hs
-- Flags redundant 'flag == True' (suggests 'flag') and unused binding 'temp'.
module OfficialStaticLinter (isActive, isActiveClean) where

isActive :: Bool -> Bool
isActive flag =
  let temp = 5 :: Int
   in flag == True

isActiveClean :: Bool -> Bool
isActiveClean flag = flag

main :: IO ()
main = print (isActive True, isActiveClean True)
