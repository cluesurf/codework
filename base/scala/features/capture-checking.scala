import language.experimental.captureChecking

trait File:
  def readLine(): String

def withFile[T](body: File^ => T): T =
  val handle: File^ = new File:
    def readLine(): String = "ok"
  body(handle)

@main def run(): Unit =
  println(withFile(file => file.readLine()))
  // Capture error: withFile(file => () => file.readLine())
