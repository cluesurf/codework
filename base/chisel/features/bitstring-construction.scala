import chisel3._
import chisel3.util.Cat

class HeaderPacker extends Module {
  val io = IO(new Bundle {
    val header = Output(UInt(16.W))
    val highByte = Output(UInt(8.W))
    val lowByte  = Output(UInt(8.W))
  })
  val version = 6.U(4.W)
  val flags   = 3.U(4.W)
  val length  = 42.U(8.W)
  val packed  = Cat(version, flags, length)
  io.header   := packed
  io.highByte := packed(15, 8) // 0x63 (99)
  io.lowByte  := packed(7, 0)  // 0x2A (42)
}
