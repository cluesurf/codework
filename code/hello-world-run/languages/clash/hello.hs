module Hello where
import Clash.Prelude

hello :: Signal System String
hello = pure "Hello, World!"

main :: IO ()
main = putStrLn "Hello, World!"
