export class MatrixSummary {
  size: int;
  trace: double;
  total: double;
  firstCorner: double;
  middleCorner: double;
  lastCorner: double;

  constructor(size: int, trace: double, total: double, firstCorner: double, middleCorner: double, lastCorner: double) {
    this.size = size;
    this.trace = trace;
    this.total = total;
    this.firstCorner = firstCorner;
    this.middleCorner = middleCorner;
    this.lastCorner = lastCorner;
  }
}

export function multiplyMatrices(size: int, left: double[], right: double[]): MatrixSummary {
  const cells: int = size * size;
  const product: double[] = new double[cells];

  for (let row: int = 0; row < size; row++) {
    const rowOffset: int = row * size;
    for (let inner: int = 0; inner < size; inner++) {
      const leftValue: double = left[rowOffset + inner];
      const innerOffset: int = inner * size;
      for (let column: int = 0; column < size; column++) {
        product[rowOffset + column] += leftValue * right[innerOffset + column];
      }
    }
  }

  let trace: double = 0.0;
  let total: double = 0.0;
  for (let index: int = 0; index < size; index++) {
    trace += product[index * size + index];
  }
  for (let index: int = 0; index < cells; index++) {
    total += product[index];
  }

  const middle: int = size / 2;
  return new MatrixSummary(
    size,
    trace,
    total,
    product[0],
    product[middle * size + middle],
    product[cells - 1],
  );
}
