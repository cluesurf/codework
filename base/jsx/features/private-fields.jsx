export class SecretCounter {
  #count = 0

  next() {
    this.#count += 1
    return this.#count
  }
}

export const counter = new SecretCounter()
// Accessing counter.#count outside SecretCounter is a syntax error.
export const sequence = [counter.next(), counter.next()]
