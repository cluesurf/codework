module demo.RadixLiterals

import java.lang.Integer

function main = |args| {
  let fromBinary = Integer.parseInt("101010", 2)
  let fromOctal = Integer.parseInt("52", 8)
  let fromHex = Integer.parseInt("2A", 16)
  let allEqual = fromBinary == 42 and fromOctal == 42 and fromHex == 42
  println([fromBinary, fromOctal, fromHex, allEqual])
}
