class Meters {
  constructor(value) {
    this.value = value
  }

  [Symbol.toPrimitive](hint) {
    return hint === 'string' ? `${this.value}m` : this.value
  }
}

function walkDistance(distance) {
  const meters = distance instanceof Meters ? distance : new Meters(Number(distance))
  return `${meters}`
}

const twelve = new Meters(12)
console.log(walkDistance(5))
console.log(walkDistance(twelve))
console.log(twelve + 3)
