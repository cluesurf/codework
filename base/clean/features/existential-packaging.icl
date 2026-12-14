module Main

import StdEnv

class Render a where
    render :: a -> String

:: TextNode   = TextNode String
:: NumberNode = NumberNode Int
:: Renderable = E.a: Renderable a & Render a

instance Render TextNode where render (TextNode s) = s
instance Render NumberNode where render (NumberNode n) = toString n

renderBox :: Renderable -> String
renderBox (Renderable x) = render x

Start :: [String]
Start = map renderBox [Renderable (TextNode "hi"), Renderable (NumberNode 9)]
