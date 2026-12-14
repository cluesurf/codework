module ExpressionBlocks (area) where

area :: Int
area =
  let width = 6
      height = 7
   in width * height

-- width is not visible outside the let block:
-- leakedWidth = width -- Variable not in scope: width

main :: IO ()
main = print area
