module Main;

import StdEnv;

clamp :: Int Int Int -> Int;
clamp value low high = case value of {
    v | v < low  -> low;
      | v > high -> high;
      | otherwise -> v;
};

Start :: (Int, Int, Int);
Start = (clamp -5 0 10, clamp 25 0 10, clamp 7 0 10);
