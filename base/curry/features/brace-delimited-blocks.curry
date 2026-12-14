module BraceDelimitedBlocks (clamp) where {

clamp :: Ord a => a -> a -> a -> a;
clamp value low high = case compare value low of {
  LT -> low;
  _  -> case compare value high of {
    GT -> high;
    _  -> value
  }
};

main :: IO ();
main = do {
  print (clamp (15 :: Int) 0 10);
  print (clamp (-3 :: Int) 0 10);
  print (clamp (7 :: Int) 0 10)
}
}
