class SecretCounter {
  #count = 0

  next() {
    this.#count += 1
    return this.#count
  }
}

const counter = new SecretCounter()
console.log(counter.next(), counter.next())
