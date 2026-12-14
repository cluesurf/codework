interface Ordered<T> {
  compareTo(other: T): i32;
}

export class Score implements Ordered<Score> {
  value: i32;
  constructor(value: i32) { this.value = value; }
  compareTo(other: Score): i32 { return this.value - other.value; }
}

export class Word implements Ordered<Word> {
  text: string;
  constructor(text: string) { this.text = text; }
  compareTo(other: Word): i32 {
    return this.text < other.text ? -1 : this.text > other.text ? 1 : 0;
  }
}

export class Token {}

export function largest<T extends Ordered<T>>(first: T, second: T): T {
  return first.compareTo(second) >= 0 ? first : second;
}

assert(largest<Score>(new Score(7), new Score(12)).value == 12);
assert(largest<Word>(new Word("apple"), new Word("pear")).text == "pear");
// Compile error: Token does not satisfy Ordered<Token>.
// largest<Token>(new Token(), new Token());
