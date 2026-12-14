import scala.collection.mutable.ListBuffer

def runWithCleanup(shouldFail: Boolean, log: ListBuffer[String]): Unit =
  log += "open"
  try
    if shouldFail then throw RuntimeException("failed")
  finally
    log += "closed"

@main def run(): Unit =
  val okLog = ListBuffer.empty[String]
  runWithCleanup(false, okLog)
  println(okLog.toList)
  val failLog = ListBuffer.empty[String]
  try runWithCleanup(true, failLog)
  catch case _: RuntimeException => ()
  println(failLog.toList)
