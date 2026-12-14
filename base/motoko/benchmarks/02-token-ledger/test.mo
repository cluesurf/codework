import Code "code";

let ledger = Code.TokenLedger("owner");

switch (ledger.mint("stranger", "alice", 100)) {
  case (#err(#Unauthorized)) {};
  case (_) { assert false };
};

switch (ledger.mint("owner", "alice", 1000)) {
  case (#ok(1000)) {};
  case (_) { assert false };
};

switch (ledger.transfer("alice", "bob", 350)) {
  case (#ok(true)) {};
  case (_) { assert false };
};

assert (ledger.balanceOf("alice") == 650);
assert (ledger.balanceOf("bob") == 350);
assert (ledger.getTotalSupply() == 1000);

switch (ledger.transfer("alice", "bob", 700)) {
  case (#err(#InsufficientBalance)) {};
  case (_) { assert false };
};
