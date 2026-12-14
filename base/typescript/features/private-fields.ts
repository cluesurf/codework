class SecretCounter {
  #count = 0

  next(): number {
    this.#count += 1
    return this.#count
  }
}

const counter = new SecretCounter()
console.log(counter.next(), counter.next())
