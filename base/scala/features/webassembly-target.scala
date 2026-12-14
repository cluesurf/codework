// Compile Scala 3 to WebAssembly (WasmGC) via Scala.js 1.17+:
// scala-cli --power package --js --js-version 1.17.0 --js-module-kind es --js-emit-wasm webassembly-target.scala -o math.wasm
import scala.scalajs.js.annotation.JSExportTopLevel

@JSExportTopLevel("add")
def add(a: Int, b: Int): Int =
  a + b

@main def run(): Unit =
  println(add(20, 22))
