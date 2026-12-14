define class <bank-account> (<object>)
  constant slot owner :: <string>, required-init-keyword: owner:;
  slot balance :: <integer> = 0, init-keyword: balance:;
end class;

define method deposit (account :: <bank-account>, amount :: <integer>)
 => (updated :: <integer>)
  account.balance := account.balance + amount;
  account.balance
end method;

let ada = make(<bank-account>, owner: "Ada", balance: 100);
let lin = make(<bank-account>, owner: "Lin", balance: 100);
deposit(ada, 50); // 150 while lin.balance stays 100
