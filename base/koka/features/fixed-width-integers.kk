import std/num/int32
import std/num/int64

pub fun main()
  val small : int8 = 127.int8
  val port : int16 = 65535.int16
  val counter : int64 = 1_000_000_000_000.int64
  val port-u16 = and(port.int.int32, 0xFFFF.int32)
  println("int8 (1 byte): " ++ small.int.show)
  println("int16 (2 bytes): " ++ port-u16.show)
  println("int64 (8 bytes): " ++ counter.show)
