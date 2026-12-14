trait Serializer[T]:
  def serialize(value: T): String

given Serializer[Int] with
  def serialize(value: Int): String = value.toString

given Serializer[String] with
  def serialize(value: String): String = s"\"$value\""

def encode[T](value: T)(using serializer: Serializer[T]): String =
  serializer.serialize(value)

@main def run(): Unit =
  println(encode(42))
  println(encode("ok"))
