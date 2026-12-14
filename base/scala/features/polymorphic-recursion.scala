enum Nest[T]:
  case Leaf(value: T)
  case Branch(child: Nest[(T, T)])

def depth[T](tree: Nest[T]): Int = tree match
  case Nest.Leaf(_) => 0
  case Nest.Branch(child) => 1 + depth[(T, T)](child)

@main def run(): Unit =
  val shallow = Nest.Leaf(1)
  val nested = Nest.Branch(Nest.Branch(Nest.Leaf(((1, 2), (3, 4)))))
  println(depth(shallow))
  println(depth(nested))
