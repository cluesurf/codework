{-# LANGUAGE TypeFamilies #-}
newtype IntArray = IntArray [Int]

type family ElementOf c where
  ElementOf String = Char
  ElementOf IntArray = Int

class HasHead c where
  headItem :: c -> ElementOf c

instance HasHead String where
  headItem (c : _) = c

instance HasHead IntArray where
  headItem (IntArray (x : _)) = x

main :: IO ()
main = print (headItem "hello", headItem (IntArray [9, 8]))
