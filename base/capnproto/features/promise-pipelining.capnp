@0xeb7f88bb95a5033d;

interface Account {
  getBalance @0 () -> (balance :Int64);
}

interface Bank {
  # Returning an Account capability lets the caller pipeline getBalance()
  # directly onto the unresolved promise in a single round trip.
  getAccount @0 (accountId :UInt64) -> (account :Account);
}

interface BalanceClient {
  pipelinedBalance @0 (bank :Bank, accountId :UInt64) -> (balance :Int64);
}

const sampleAccountId :UInt64 = 1;
const expectedBalance :Int64 = 250;
