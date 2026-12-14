#let allocator-name = state("allocator", "ambient")
#let allocation-count = state("alloc-count", 0)

#let allocate-tag(name) = context {
  let current = allocator-name.get()
  if current == "counting" {
    allocation-count.update(count => count + 1)
  }
  [#name (#current)]
}

#[
  #allocator-name.update("counting")
  #allocate-tag("alpha")
  #allocator-name.update("ambient")
]

#allocate-tag("beta")
