import scala.collection.mutable.ArrayBuffer

trait Animal:
  def name: String

case class Dog(name: String) extends Animal

def copyItems[T](
  source: ArrayBuffer[? <: T],
  destination: ArrayBuffer[? >: T],
): Unit =
  for item <- source do
    destination += item

@main def run(): Unit =
  val dogs = ArrayBuffer(Dog("Rex"))
  val animals = ArrayBuffer.empty[Animal]
  copyItems[Animal](dogs, animals)
  println(animals)
