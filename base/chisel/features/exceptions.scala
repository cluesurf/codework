import chisel3._

def parsePositive(text: String): Int = {
  val value = text.toInt
  if (value <= 0) throw new IllegalArgumentException(s"Non-positive: $value")
  value
}

def safeParse(text: String): Int =
  try parsePositive(text)
  catch { case _: IllegalArgumentException => 0 }
