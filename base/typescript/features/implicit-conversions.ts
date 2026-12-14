export class Meters {
  readonly value: number

  constructor(value: number) {
    this.value = value
  }

  [Symbol.toPrimitive](hint: 'string' | 'number' | 'default'): string | number {
    return hint === 'string' ? `${this.value}m` : this.value
  }
}

export type MetersInput = Meters | number

export function walkDistance(distance: MetersInput): string {
  const meters = distance instanceof Meters ? distance : new Meters(distance)
  return `${meters}`
}

const twelve = new Meters(12)
console.log(walkDistance(5))
console.log(walkDistance(twelve))
console.log(Number(twelve) + 3)
