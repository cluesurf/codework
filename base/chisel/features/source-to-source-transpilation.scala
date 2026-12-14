import chisel3._
import circt.stage.ChiselStage

class GreetRom(message: String) extends Module {
  val io = IO(new Bundle { val length = Output(UInt(8.W)) })
  io.length := message.length.U(8.W)
}

object TranspileVerilog extends App {
  def greet(name: String): String = s"Hello, $name!"
  // Transpiles Chisel Scala DSL through FIRRTL into readable SystemVerilog
  val verilog: String = ChiselStage.emitSystemVerilog(new GreetRom(greet("Ada")))
  println(verilog)
}
