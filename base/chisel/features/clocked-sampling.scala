import chisel3._
import chisel3.util.RegEnable

class ClockedSampler extends Module {
  val io = IO(new Bundle {
    val data    = Input(UInt(8.W))
    val mask    = Input(Bool())
    val sampled = Output(UInt(8.W))
  })
  // Captures data only on cycles where mask is true and holds last sample
  io.sampled := RegEnable(io.data, 0.U(8.W), io.mask)
}
