module TypeAliases (Point2D, manhattan) where

type Point2D = (Double, Double)

manhattan :: Point2D -> Double
manhattan (x, y) = abs x + abs y

main :: IO ()
main = print (manhattan (3.0, 4.0))
