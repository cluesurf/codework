@0xba00338d42e2f068;

struct Account {
  id @0 :UInt64;
}

struct Customer {
  id @0 :UInt64;
}

interface AccountRegistry {
  # Accepts only Account; passing Customer is a compile-time type error.
  closeAccount @0 (account :Account) -> (status :Text);
}

const activeAccount :Account = (id = 1);
const closedStatus :Text = "closed-1";
