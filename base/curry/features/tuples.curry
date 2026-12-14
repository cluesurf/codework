module Tuples (pioneer) where

pioneer :: (String, Int)
pioneer = ("Ada", 1843)

main :: IO ()
main = do
  putStrLn (fst pioneer)
  print (snd pioneer)
