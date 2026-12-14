/ Arguments are passed by value (copy-on-write), leaving caller bindings intact.
addTenLocally:{[amount]
  amount:amount+10
  amount}

price:50
returned:addTenLocally price
(returned;price)   / 60 50
