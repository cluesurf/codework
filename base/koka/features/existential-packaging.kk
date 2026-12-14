pub struct text-node
  text : string

pub struct number-node
  value : int

pub type renderable
  con Renderable<a>(item : a, render-fn : (a) -> string)

pub fun render-all(items : list<renderable>) : list<string>
  items.map fn(entry)
    match entry
      Renderable(item, render-fn) -> render-fn(item)

pub fun main()
  val nodes = [
    Renderable(Text-node("hi"), fn(t) t.text),
    Renderable(Number-node(9), fn(n) n.value.show)
  ]
  println(render-all(nodes).join(", "))
