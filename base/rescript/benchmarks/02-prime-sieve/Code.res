@new external makeUint8Array: int => array<int> = "Uint8Array"

let sievePrimes = (limit: int): (int, int, bigint) => {
  if limit < 2 {
    (0, 0, 0n)
  } else {
    let composite = makeUint8Array(limit + 1)
    composite->Array.setUnsafe(0, 1)
    composite->Array.setUnsafe(1, 1)

    let factor = ref(2)
    while factor.contents * factor.contents <= limit {
      if composite->Array.getUnsafe(factor.contents) == 0 {
        let multiple = ref(factor.contents * factor.contents)
        while multiple.contents <= limit {
          composite->Array.setUnsafe(multiple.contents, 1)
          multiple := multiple.contents + factor.contents
        }
      }
      factor := factor.contents + 1
    }

    let count = ref(0)
    let lastPrime = ref(0)
    let total = ref(0n)
    let candidate = ref(2)
    while candidate.contents <= limit {
      if composite->Array.getUnsafe(candidate.contents) == 0 {
        count := count.contents + 1
        lastPrime := candidate.contents
        total := BigInt.add(total.contents, BigInt.fromInt(candidate.contents))
      }
      candidate := candidate.contents + 1
    }
    (count.contents, lastPrime.contents, total.contents)
  }
}
