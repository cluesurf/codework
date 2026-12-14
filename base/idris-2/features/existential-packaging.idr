module ExistentialPackaging

interface Renderable a where
  render : a -> String

record TextNode where
  constructor MkTextNode
  content : String

record NumberNode where
  constructor MkNumberNode
  amount : Int

Renderable TextNode where
  render node = node.content

Renderable NumberNode where
  render node = show node.amount

data AnyRenderable : Type where
  Pack : Renderable a => a -> AnyRenderable

renderAll : List AnyRenderable -> List String
renderAll = map (\(Pack item) => render item)

rendered : List String
rendered = renderAll [Pack (MkTextNode "hi"), Pack (MkNumberNode 9)]
