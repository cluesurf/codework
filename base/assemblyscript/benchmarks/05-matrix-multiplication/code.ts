export class MatrixSummary {
  size: i32;
  trace: f64;
  total: f64;
  firstCorner: f64;
  middleCorner: f64;
  lastCorner: f64;

  constructor(size: i32, trace: f64, total: f64, firstCorner: f64, middleCorner: f64, lastCorner: f64) {
    this.size = size;
    this.trace = trace;
    this.total = total;
    this.firstCorner = firstCorner;
    this.middleCorner = middleCorner;
    this.lastCorner = lastCorner;
  }
}

export function multiplyMatrices(size: i32, left: Float64Array, right: Float64Array): MatrixSummary {
  const cells = size * size;
  const product = new Float64Array(cells);

  for (let row: i32 = 0; row < size; row++) {
    const rowOffset = row * size;
    for (let inner: i32 = 0; inner < size; inner++) {
      const leftValue = unchecked(left[rowOffset + inner]);
      const innerOffset = inner * size;
      for (let column: i32 = 0; column < size; column++) {
        const index = rowOffset + column;
        unchecked(product[index] = unchecked(product[index]) + leftValue * unchecked(right[innerOffset + column]));
      }
    }
  }

  let trace: f64 = 0.0;
  let total: f64 = 0.0;
  for (let index: i32 = 0; index < size; index++) {
    trace += unchecked(product[index * size + index]);
  }
  for (let index: i32 = 0; index < cells; index++) {
    total += unchecked(product[index]);
  }

  const middle = size / 2;
  return new MatrixSummary(
    size,
    trace,
    total,
    unchecked(product[0]),
    unchecked(product[middle * size + middle]),
    unchecked(product[cells - 1]),
  );
}
