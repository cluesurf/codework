import { countWords, WordSummary } from "./code";

function main(): void {
  const summary: WordSummary = countWords("Alpha beta alpha gamma, Beta! alpha delta123gamma", 10);
  for (let index: int = 0; index < summary.entries.length; index++) {
    console.log(`${summary.entries[index].word} ${summary.entries[index].count}`);
  }
  console.log(`total ${summary.totalWords} unique ${summary.uniqueWords}`);
}
