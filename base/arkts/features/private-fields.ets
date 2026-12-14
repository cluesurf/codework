export class SecretCounter {
  private count: number = 0;

  next(): number {
    this.count += 1;
    return this.count;
  }
}

const counter: SecretCounter = new SecretCounter();
console.log(counter.next());
console.log(counter.next());
// Accessing counter.count outside SecretCounter fails compile-time visibility checks.
