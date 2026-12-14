@new external makeFloat64Array: int => array<float> = "Float64Array"

type matrixSummary = {
  size: int,
  trace: float,
  total: float,
  firstCorner: float,
  middleCorner: float,
  lastCorner: float,
}

let multiplyMatrices = (size: int, left: array<float>, right: array<float>): matrixSummary => {
  let product = makeFloat64Array(size * size)
  for row in 0 to size - 1 {
    let rowOffset = row * size
    for inner in 0 to size - 1 {
      let leftValue = left->Array.getUnsafe(rowOffset + inner)
      let innerOffset = inner * size
      for column in 0 to size - 1 {
        let index = rowOffset + column
        product->Array.setUnsafe(
          index,
          product->Array.getUnsafe(index) +. leftValue *. right->Array.getUnsafe(innerOffset + column),
        )
      }
    }
  }

  let trace = ref(0.0)
  let total = ref(0.0)
  for index in 0 to size - 1 {
    trace := trace.contents +. product->Array.getUnsafe(index * size + index)
  }
  for index in 0 to size * size - 1 {
    total := total.contents +. product->Array.getUnsafe(index)
  }
  let middle = size / 2
  {
    size,
    trace: trace.contents,
    total: total.contents,
    firstCorner: product->Array.getUnsafe(0),
    middleCorner: product->Array.getUnsafe(middle * size + middle),
    lastCorner: product->Array.getUnsafe(size * size - 1),
  }
}
