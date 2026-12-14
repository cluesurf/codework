% Distinct enum constructor types are nominally incompatible even with identical payloads.
enum Account = Account(1..1000);
enum Customer = Customer(1..1000);

function string: close_account(Account: account) =
  "closed-" ++ show(Account^-1(account));

Account: primary_account = Account(1);
Customer: primary_customer = Customer(1);

string: status = close_account(primary_account);
% Calling `close_account(primary_customer)` is a compile-time nominal type error.

constraint assert(status == "closed-1", "expected closed-1");

solve satisfy;
output [
  status, "\n"
];
