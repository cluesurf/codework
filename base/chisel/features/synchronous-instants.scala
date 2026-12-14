import chisel3._

class InstantHandshake extends Module {
  val io = IO(new Bundle {
    val start = Input(Bool())
    val ready = Output(Bool())
    val done  = Output(Bool())
  })
  val readyWire = Wire(Bool())
  readyWire := io.start
  // Branch B reacts to readyWire combinationally in the same logical tick
  io.ready := readyWire
  io.done  := readyWire
}
