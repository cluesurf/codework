export class Account {
  id: number;

  constructor(id: number) {
    this.id = id;
  }
}

export class Customer {
  id: number;

  constructor(id: number) {
    this.id = id;
  }
}

export function closeAccount(account: Account): string {
  return `closed-${account.id}`;
}

const account: Account = new Account(1);
const customer: Customer = new Customer(1);
// ArkTS enforces nominal class identity: closeAccount(customer) is rejected at compile time.
console.log(closeAccount(account), customer.id);
