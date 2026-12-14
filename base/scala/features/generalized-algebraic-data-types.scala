enum Expr[A]:
  case IntLit(value: Int) extends Expr[Int]
  case BoolLit(value: Boolean) extends Expr[Boolean]
  case Add(left: Expr[Int], right: Expr[Int]) extends Expr[Int]

def eval[A](expr: Expr[A]): A = expr match
  case Expr.IntLit(value) => value
  case Expr.BoolLit(value) => value
  case Expr.Add(left, right) => eval(left) + eval(right)

@main def run(): Unit =
  val sum: Int = eval(Expr.Add(Expr.IntLit(2), Expr.IntLit(5)))
  val flag: Boolean = eval(Expr.BoolLit(true))
  println(s"$sum $flag")
