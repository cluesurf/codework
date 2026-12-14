type Unwrap<T> = T extends Array<infer Item> ? Item : T

const textItem: Unwrap<string[]> = 'Ada'
const plainNumber: Unwrap<number> = 42

console.log(textItem, plainNumber)
