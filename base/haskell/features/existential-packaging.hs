{-# LANGUAGE ExistentialQuantification #-}
module ExistentialPackaging (Renderable (..), AnyRenderable (..), renderAll) where

class Renderable a where
  render :: a -> String

newtype TextNode = TextNode String
newtype NumberNode = NumberNode Int

instance Renderable TextNode where
  render (TextNode text) = text

instance Renderable NumberNode where
  render (NumberNode value) = show value

data AnyRenderable = forall a. Renderable a => AnyRenderable a

renderAll :: [AnyRenderable] -> [String]
renderAll = map (\(AnyRenderable item) -> render item)

main :: IO ()
main = print (renderAll [AnyRenderable (TextNode "hi"), AnyRenderable (NumberNode 9)])
