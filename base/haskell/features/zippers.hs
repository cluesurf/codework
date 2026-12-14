module Zippers (Tree (..), Zipper, fromTree, goDown, goRight, replace, toTop) where

data Tree a = Leaf a | Branch [Tree a] deriving (Eq, Show)
data Crumb a = Crumb [Tree a] [Tree a] deriving (Eq, Show)
type Zipper a = (Tree a, [Crumb a])

fromTree :: Tree a -> Zipper a
fromTree tree = (tree, [])

goDown, goRight, goUp :: Zipper a -> Maybe (Zipper a)
goDown (Branch (first : rest), crumbs) = Just (first, Crumb [] rest : crumbs)
goDown _ = Nothing
goRight (cur, Crumb left (next : right) : crumbs) = Just (next, Crumb (cur : left) right : crumbs)
goRight _ = Nothing
goUp (cur, Crumb left right : crumbs) = Just (Branch (reverse left ++ cur : right), crumbs)
goUp _ = Nothing

replace :: Tree a -> Zipper a -> Zipper a
replace replacement (_, crumbs) = (replacement, crumbs)

toTop :: Zipper a -> Tree a
toTop zipper = maybe (fst zipper) toTop (goUp zipper)

main :: IO ()
main = do
  let original = Branch [Leaf (1 :: Int), Branch [Leaf 2, Leaf 3], Leaf 4]
      updated = toTop . replace (Leaf 20) <$> (goDown (fromTree original) >>= goRight >>= goDown)
  print (updated, original)
