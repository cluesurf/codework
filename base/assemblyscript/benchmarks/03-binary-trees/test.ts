import { runBinaryTrees } from "./code";

export function run(maximumDepth: i32 = 14): string {
  return runBinaryTrees(maximumDepth).join("\n");
}

export function _start(): void {
  const lines = runBinaryTrees(6);
  assert(lines.length == 4);
  assert(lines[0] == "stretch tree of depth 7\t check: 255");
  assert(lines[3] == "long lived tree of depth 6\t check: 127");
}
