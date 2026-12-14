def recordPing(): Unit = ()

def verifyUnit(): Boolean =
  val done: Unit = recordPing()
  done == ()

@main def run(): Unit =
  println(verifyUnit())
