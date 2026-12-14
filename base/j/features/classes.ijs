NB. Locale classes share methods while each conew instance owns isolated state.
coclass 'BankAccount'

create =: 3 : 0
  'owner balance' =: y
)

deposit =: 3 : 0
  balance =: balance + y
)

cocurrent 'base'
alice =: ('Alice' ; 100) conew 'BankAccount'
bob =: ('Bob' ; 20) conew 'BankAccount'

alice_after =: deposit__alice 50   NB. 150
bob_balance =: balance__bob        NB. 20
ok =: (alice_after = 150) *. (bob_balance = 20)
