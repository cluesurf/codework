import chisel3._

object ImmutablePort {
  val port = 8080
  val nextPort = port + 1
  // port = 9090 // compile error: reassignment to val
}
