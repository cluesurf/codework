// Compile to WebAssembly:
//   koka --target=wasm -O2 webassembly-target.kk
import std/num/int32

pub fun add(a : int32, b : int32) : int32
  a + b

pub fun main()
  println(add(20.int32, 22.int32).show)
