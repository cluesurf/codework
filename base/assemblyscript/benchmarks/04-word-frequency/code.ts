export class WordEntry {
  word: string;
  count: i32;

  constructor(word: string, count: i32) {
    this.word = word;
    this.count = count;
  }
}

export class WordSummary {
  entries: Array<WordEntry>;
  totalWords: i32;
  uniqueWords: i32;

  constructor(entries: Array<WordEntry>, totalWords: i32, uniqueWords: i32) {
    this.entries = entries;
    this.totalWords = totalWords;
    this.uniqueWords = uniqueWords;
  }
}

export function countWords(text: string, topCount: i32): WordSummary {
  const counts = new Map<string, i32>();
  let totalWords: i32 = 0;
  let start: i32 = -1;
  const length = text.length;

  for (let index: i32 = 0; index <= length; index++) {
    const code: i32 = index < length ? text.charCodeAt(index) : 0;
    const isLetter = (code >= 65 && code <= 90) || (code >= 97 && code <= 122);
    if (isLetter) {
      if (start < 0) start = index;
    } else if (start >= 0) {
      const word = text.slice(start, index).toLowerCase();
      const existing = counts.has(word) ? counts.get(word) : 0;
      counts.set(word, existing + 1);
      totalWords += 1;
      start = -1;
    }
  }

  const keys = counts.keys();
  const entries = new Array<WordEntry>(keys.length);
  for (let index: i32 = 0; index < keys.length; index++) {
    const key = unchecked(keys[index]);
    unchecked(entries[index] = new WordEntry(key, counts.get(key)));
  }

  entries.sort((left: WordEntry, right: WordEntry): i32 => {
    if (left.count != right.count) return right.count - left.count;
    if (left.word < right.word) return -1;
    if (left.word > right.word) return 1;
    return 0;
  });

  const uniqueWords = entries.length;
  const limit = topCount < uniqueWords ? topCount : uniqueWords;
  return new WordSummary(entries.slice(0, limit), totalWords, uniqueWords);
}
