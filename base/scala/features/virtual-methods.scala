open class Animal:
  def sound(): String = "silent"

class Dog extends Animal:
  override def sound(): String = "woof"

class Cat extends Animal:
  override def sound(): String = "meow"

@main def run(): Unit =
  val animals: List[Animal] = List(Dog(), Cat())
  println(animals.map(_.sound()))
