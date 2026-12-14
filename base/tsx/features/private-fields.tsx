export class SecretCounter {
  #count = 0;

  next(): number {
    this.#count += 1;
    return this.#count;
  }
}

const counter = new SecretCounter();
// counter.#count -> compile and syntax error: Private field must be declared in an enclosing class.
console.log(counter.next());
console.log(counter.next());
