#let bump-slot(counts, index) = {
  let calls = 0
  let select-once() = {
    index
  }
  let target = select-once()
  calls += 1
  counts.at(target) += 5
  (counts: counts, calls: calls)
}

#let result = bump-slot((10, 20), 1)
#assert.eq(result.counts, (10, 25))
#assert.eq(result.calls, 1)
