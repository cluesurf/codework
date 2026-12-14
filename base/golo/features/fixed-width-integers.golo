module demo.FixedWidthIntegers

import java.lang.Byte
import java.lang.Character
import java.lang.Long

function main = |args| {
  let small = Byte.valueOf("127")
  let port = Character.valueOf(65535: charValue())
  let counter = 1000000000000_L
  println([small, Byte.BYTES, Character.codePointAt(port: toString(), 0), Character.BYTES, counter, Long.BYTES])
}
