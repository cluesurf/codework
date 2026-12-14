<?lasso
define BankAccount => type {
  data public owner::string, public balance::integer = 0
  public onCreate(owner::string, balance::integer = 0) => {
    .owner = #owner
    .balance = #balance
  }
  public deposit(amount::integer)::integer => {
    .balance += #amount
    return .balance
  }
}

local(first = BankAccount('Ada', 100))
local(second = BankAccount('Lin', 100))
stdoutnl(array(#first->deposit(50), #second->balance))
?>
