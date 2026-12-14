type Box<T> = { value: T }
type Boxed<T extends readonly unknown[]> = {
  [K in keyof T]: Box<T[K]>
}

const pair: Boxed<[number, string]> = [{ value: 1 }, { value: 'ok' }]
console.log(pair[0].value, pair[1].value)
