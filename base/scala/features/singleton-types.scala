val readyTag: "ready" = "ready"

def acceptOnlyReady(tag: readyTag.type): Boolean = tag == readyTag

@main def run(): Unit =
  println(acceptOnlyReady(readyTag))
  // Compile-time singleton type error: acceptOnlyReady("pending")
