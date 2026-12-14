module TypeAliases (Point2D, manhattan) where

type Point2D = (Float, Float)

manhattan :: Point2D -> Float
manhattan (x, y) = abs x + abs y

main :: IO ()
main = print (manhattan (3.0, 4.0))
