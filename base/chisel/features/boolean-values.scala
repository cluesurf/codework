import chisel3._

class FlagLogic extends Module {
  val io = IO(new Bundle {
    val allow = Output(Bool())
    val block = Output(Bool())
  })
  val isReady  = true.B
  val hasError = false.B
  io.allow := isReady && !hasError
  io.block := !isReady || hasError
}
