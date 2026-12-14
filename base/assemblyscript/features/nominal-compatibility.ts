export class Account {
  id: i32;
  constructor(id: i32) {
    this.id = id;
  }
}

export class Customer {
  id: i32;
  constructor(id: i32) {
    this.id = id;
  }
}

export function closeAccount(account: Account): string {
  return `closed-${account.id}`;
}

assert(closeAccount(new Account(1)) == "closed-1");
// Compile error: AssemblyScript uses nominal class typing, rejecting Customer here.
// closeAccount(new Customer(1));
