import { countWords } from "./code";

export function _start(): void {
  const summary = countWords("Alpha beta alpha gamma, Beta! alpha delta123gamma", 10);
  assert(summary.totalWords == 8);
  assert(summary.uniqueWords == 4);
  assert(summary.entries[0].word == "alpha" && summary.entries[0].count == 3);
  assert(summary.entries[1].word == "beta" && summary.entries[1].count == 2);
}
