#let area = {
  let width = 6
  let height = 7
  width * height
}

// `width` and `height` remain strictly scoped inside the block.
#assert.eq(area, 42)
