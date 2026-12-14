module demo.Exceptions

import java.lang.Integer
import java.lang.IllegalArgumentException

function parsePositive = |text| {
  let n = Integer.parseInt(text)
  if n <= 0 {
    throw IllegalArgumentException("must be positive")
  }
  return n
}

function safeParse = |text| {
  try {
    return parsePositive(text)
  } catch (e) {
    return 0
  }
}

function main = |args| {
  println([safeParse("-4"), safeParse("12")])
}
