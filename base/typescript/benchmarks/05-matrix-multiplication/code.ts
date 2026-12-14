export interface MatrixStats {
  size: number
  trace: number
  sum: number
  corners: [number, number, number]
}

export function multiplyMatrices(
  size: number,
  left: Float64Array,
  right: Float64Array,
): Float64Array {
  const product = new Float64Array(size * size)
  for (let row = 0; row < size; row++) {
    const rowOffset = row * size
    for (let inner = 0; inner < size; inner++) {
      const scale = left[rowOffset + inner]!
      const rightOffset = inner * size
      for (let col = 0; col < size; col++) {
        product[rowOffset + col] += scale * right[rightOffset + col]!
      }
    }
  }
  return product
}

export function summarizeMatrix(size: number, product: Float64Array): MatrixStats {
  const count = size * size
  let trace = 0
  let sum = 0
  for (let i = 0; i < size; i++) trace += product[i * size + i]!
  for (let i = 0; i < count; i++) sum += product[i]!
  const mid = Math.floor(size / 2)
  return {
    size,
    trace,
    sum,
    corners: [product[0]!, product[mid * size + mid]!, product[count - 1]!],
  }
}
