type ToList<T> = T extends unknown ? T[] : never

type Distributed = ToList<string | number>

const words: Distributed = ['a', 'b']
const numbers: Distributed = [1, 2]

// @ts-expect-error TS2322: mixed (string | number)[] is rejected by string[] | number[]
const mixed: Distributed = ['a', 1]

console.log(words, numbers, mixed)
