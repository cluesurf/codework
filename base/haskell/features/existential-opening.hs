{-# LANGUAGE ExistentialQuantification #-}
module ExistentialOpening (Shape (..), AnyShape (..), Circle (..), Square (..), inspectShape, inspectAny) where

class Shape s where
  shapeName :: s -> String
  shapeArea :: s -> Int

newtype Circle = Circle Int
newtype Square = Square Int

instance Shape Circle where
  shapeName _ = "Circle"
  shapeArea (Circle radius) = floor (pi * fromIntegral (radius * radius) :: Double)

instance Shape Square where
  shapeName _ = "Square"
  shapeArea (Square side) = side * side

data AnyShape = forall s. Shape s => AnyShape s

inspectShape :: Shape s => s -> String
inspectShape shape = shapeName shape ++ " area=" ++ show (shapeArea shape)

inspectAny :: AnyShape -> String
inspectAny (AnyShape shape) = inspectShape shape

main :: IO ()
main = mapM_ (putStrLn . inspectAny) [AnyShape (Circle 3), AnyShape (Square 4)]
