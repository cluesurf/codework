import scala.collection.mutable.ListBuffer

def recordSign(n: Int, log: ListBuffer[String]): Unit =
  if n > 0 then
    log += "pos"
  else if n == 0 then
    log += "zero"
  else
    log += "neg"

@main def run(): Unit =
  val log = ListBuffer.empty[String]
  recordSign(4, log)
  recordSign(0, log)
  recordSign(-9, log)
  println(log.toList)
