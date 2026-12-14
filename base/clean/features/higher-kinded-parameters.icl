module Main

import StdEnv

:: Maybe a = Nothing | Just a

class Functor f where
    fmap :: (a -> b) (f a) -> f b

instance Functor Maybe where
    fmap _ Nothing  = Nothing
    fmap g (Just x) = Just (g x)

Start :: Maybe Int
Start = fmap ((+) 1) (Just 41)
