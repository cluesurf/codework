module sequenceUtil[T]

fun firstOrDefault[items: seq T, fallback: T]: T {
  some items[0] implies items[0] else fallback
}

pred checkGeneric[xs: seq T, fb: T] {
  some firstOrDefault[xs, fb]
}

run checkGeneric for 3
