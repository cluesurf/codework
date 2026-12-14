import { multiplyMatrices, MatrixSummary } from "./code";

function main(): void {
  const left: double[] = [1.0, 2.0, 3.0, 4.0];
  const right: double[] = [5.0, 6.0, 7.0, 8.0];
  const summary: MatrixSummary = multiplyMatrices(2, left, right);
  console.log(`size ${summary.size}`);
  console.log(`trace ${summary.trace.toFixed(6)}`);
  console.log(`sum ${summary.total.toFixed(6)}`);
  console.log(`corners ${summary.firstCorner.toFixed(6)} ${summary.middleCorner.toFixed(6)} ${summary.lastCorner.toFixed(6)}`);
}
