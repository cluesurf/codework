export class WordEntry {
  word: string;
  count: int;

  constructor(word: string, count: int) {
    this.word = word;
    this.count = count;
  }
}

export class WordSummary {
  entries: Array<WordEntry>;
  totalWords: int;
  uniqueWords: int;

  constructor(entries: Array<WordEntry>, totalWords: int, uniqueWords: int) {
    this.entries = entries;
    this.totalWords = totalWords;
    this.uniqueWords = uniqueWords;
  }
}

export function countWords(text: string, topCount: int): WordSummary {
  const counts: Map<string, int> = new Map<string, int>();
  let totalWords: int = 0;
  let start: int = -1;
  const length: int = text.length;

  for (let index: int = 0; index <= length; index++) {
    const code: int = index < length ? text.charCodeAt(index) as int : 0;
    const isLetter: boolean = (code >= 65 && code <= 90) || (code >= 97 && code <= 122);
    if (isLetter) {
      if (start < 0) start = index;
    } else if (start >= 0) {
      const word: string = text.slice(start, index).toLowerCase();
      const existing: int | undefined = counts.get(word);
      counts.set(word, (existing === undefined ? 0 : existing) + 1);
      totalWords += 1;
      start = -1;
    }
  }

  const entries: Array<WordEntry> = new Array<WordEntry>();
  counts.forEach((count: int, word: string) => {
    entries.push(new WordEntry(word, count));
  });

  entries.sort((left: WordEntry, right: WordEntry): number => {
    if (left.count !== right.count) return right.count - left.count;
    if (left.word < right.word) return -1;
    if (left.word > right.word) return 1;
    return 0;
  });

  const uniqueWords: int = entries.length as int;
  const limit: int = topCount < uniqueWords ? topCount : uniqueWords;
  return new WordSummary(entries.slice(0, limit), totalWords, uniqueWords);
}
