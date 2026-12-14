trait Container:
  type Item
  def get(): Item

class IntBox(value: Int) extends Container:
  type Item = Int
  def get(): Int = value

@main def run(): Unit =
  val box = IntBox(42)
  println(box.get())
