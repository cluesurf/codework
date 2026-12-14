import { multiplyMatrices } from "./code";

export function _start(): void {
  const left = new Float64Array(4);
  left[0] = 1.0; left[1] = 2.0; left[2] = 3.0; left[3] = 4.0;
  const right = new Float64Array(4);
  right[0] = 5.0; right[1] = 6.0; right[2] = 7.0; right[3] = 8.0;

  const summary = multiplyMatrices(2, left, right);
  assert(summary.size == 2);
  assert(Math.abs(summary.trace - 69.0) < 1e-6);
  assert(Math.abs(summary.total - 134.0) < 1e-6);
  assert(Math.abs(summary.firstCorner - 19.0) < 1e-6);
  assert(Math.abs(summary.lastCorner - 50.0) < 1e-6);
}
