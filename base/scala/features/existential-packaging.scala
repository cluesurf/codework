trait Renderable:
  def render(): String

case class TextNode(text: String) extends Renderable:
  def render(): String = text

case class NumberNode(value: Int) extends Renderable:
  def render(): String = value.toString

case class Packed[A <: Renderable](value: A)

def renderAll(items: List[Packed[?]]): List[String] =
  items.map(_.value.render())

@main def run(): Unit =
  val items: List[Packed[?]] = List(Packed(TextNode("hi")), Packed(NumberNode(9)))
  println(renderAll(items))
