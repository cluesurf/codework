datatype Account = Account(id: nat)
datatype Customer = Customer(id: nat)

function NatToString(n: nat): string
  decreases n
{
  var digits := "0123456789";
  if n < 10 then [digits[n]]
  else NatToString(n / 10) + [digits[n % 10]]
}

function CloseAccount(account: Account): string
{
  "closed-" + NatToString(account.id)
}

method Main() {
  var result := CloseAccount(Account(1));
  var customer := Customer(1);
  assert result == "closed-1";
  // CloseAccount(customer) is rejected because Account and Customer are nominally distinct.
  print result, ", ", customer.id, "\n";
}
