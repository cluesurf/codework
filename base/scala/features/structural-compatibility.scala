import scala.reflect.Selectable.reflectiveSelectable

type Labeled = { def label: String }

case class Product(label: String, price: Int)

def printLabel(item: Labeled): String =
  s"Label is ${item.label}"

@main def run(): Unit =
  println(printLabel(Product("Tea", 5)))
