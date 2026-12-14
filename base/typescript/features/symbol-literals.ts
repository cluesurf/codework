export const left: symbol = Symbol.for('ready')
export const right: symbol = Symbol.for('ready')
export const paused: symbol = Symbol.for('paused')

export function sameIdentity(first: symbol, second: symbol): boolean {
  return first === second
}

console.log(sameIdentity(left, right), sameIdentity(left, paused))
