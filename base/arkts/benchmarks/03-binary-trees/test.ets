import { runBinaryTrees } from "./code";

function main(): void {
  const lines: Array<string> = runBinaryTrees(14);
  for (let index: int = 0; index < lines.length; index++) {
    console.log(lines[index]);
  }
}
