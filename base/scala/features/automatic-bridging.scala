import java.util.Locale

def bridgedLength(text: String): Int =
  val foreign: java.lang.CharSequence = text
  foreign.length()

def bridgedUpper(text: String): String =
  text.toUpperCase(Locale.ENGLISH)

@main def run(): Unit =
  println(bridgedLength("hello"))
  println(bridgedUpper("hello"))
