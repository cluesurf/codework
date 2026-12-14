import chisel3._
import chisel3.util.ShiftRegister

class AckProtocolMonitor extends Module {
  val io = IO(new Bundle {
    val req = Input(Bool())
    val ack = Input(Bool())
  })
  // Enforces req |-> ##2 ack across clock edges
  val reqTwoCyclesAgo = ShiftRegister(io.req, 2, false.B, true.B)
  assert(!reqTwoCyclesAgo || io.ack, "ack must assert 2 cycles after req")
}
