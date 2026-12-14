{-# LANGUAGE ExistentialQuantification #-}

module ExistentialPackaging (Renderable (..), TextNode (..), NumberNode (..), AnyRenderable (..), renderAll) where

class Renderable a where
  render :: a -> String

newtype TextNode = TextNode String
newtype NumberNode = NumberNode Int

instance Renderable TextNode where
  render (TextNode s) = s

instance Renderable NumberNode where
  render (NumberNode n) = show n

data AnyRenderable = forall a. Renderable a => Pack a

renderAll :: [AnyRenderable] -> [String]
renderAll = map (\(Pack item) -> render item)

main :: IO ()
main = print (renderAll [Pack (TextNode "hi"), Pack (NumberNode 9)])
