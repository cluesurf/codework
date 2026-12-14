pub type nest<a>
  Leaf(value : a)
  Branch(nested : nest<(a, a)>)

pub fun depth(tree : nest<a>) : div int
  match tree
    Leaf(_) -> 0
    Branch(inner) -> 1 + depth(inner)

pub fun main()
  val shallow = Leaf(1)
  val deep = Branch(Branch(Leaf(((1, 2), (3, 4)))))
  println(depth(shallow))
  println(depth(deep))
