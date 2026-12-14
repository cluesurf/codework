let halvings = (start: int): int => {
  let n = ref(start)
  let steps = ref(0)
  while n.contents > 1 {
    n := n.contents / 2
    steps := steps.contents + 1
  }
  steps.contents
}

assert(halvings(16) == 4)
assert(halvings(1) == 0)
Console.log((halvings(16), halvings(1)))
