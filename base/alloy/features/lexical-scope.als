open util/integer

fun base: Int { 10 }

fun addBase[x: Int]: Int {
  add[x, base]
}

fun caller: Int {
  let base = 100 | addBase[5]
}

assert lexicalResolution {
  caller = 15
}

check lexicalResolution for 8 Int
