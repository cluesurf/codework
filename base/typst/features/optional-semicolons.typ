#let sum-pair(first, second) = {
  let left = first + 1
  let right = second + 1
  left + right
}

#assert.eq(sum-pair(3, 4), 9)
#assert.eq(sum-pair(0, 0), 2)
