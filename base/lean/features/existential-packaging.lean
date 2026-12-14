class Renderable (α : Type) where
  render : α → String

structure TextNode where
  text : String

structure NumberNode where
  value : Int

instance : Renderable TextNode where
  render node := node.text

instance : Renderable NumberNode where
  render node := toString node.value

structure AnyRenderable where
  {α : Type}
  [inst : Renderable α]
  value : α

def renderAll (items : List AnyRenderable) : List String :=
  items.map fun item => @Renderable.render item.α item.inst item.value

def rendered : List String :=
  renderAll [⟨TextNode.mk "hi"⟩, ⟨NumberNode.mk 9⟩]
