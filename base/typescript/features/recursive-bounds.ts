export interface Comparable<Self> {
  compareTo(other: Self): number
}

export class Version implements Comparable<Version> {
  constructor(
    readonly major: number,
    readonly minor: number,
  ) {}

  compareTo(other: Version): number {
    return this.major !== other.major
      ? this.major - other.major
      : this.minor - other.minor
  }
}

export function maximum<T extends Comparable<T>>(first: T, second: T): T {
  return first.compareTo(second) >= 0 ? first : second
}

console.log(maximum(new Version(1, 9), new Version(2, 1)))
console.log(maximum(new Version(3, 0), new Version(3, 0)))
