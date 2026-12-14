trait Base:
  def trace(): List[String] = List("Base")

trait Right extends Base:
  override def trace(): List[String] = "Right" :: super.trace()

trait Left extends Base:
  override def trace(): List[String] = "Left" :: super.trace()

class Child extends Right, Left:
  override def trace(): List[String] = "Child" :: super.trace()

@main def run(): Unit =
  println(Child().trace())
