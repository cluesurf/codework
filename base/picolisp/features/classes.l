# Class blueprint with independent instance state
(class +BankAccount)
(dm T (Owner Balance)
   (=: owner Owner)
   (=: balance Balance) )
(dm deposit> (Amount)
   (=: balance (+ (: balance) Amount)) )

(let (AccA (new '(+BankAccount) "Ada" 100)
      AccB (new '(+BankAccount) "Ben" 40) )
   (prinl (deposit> AccA 50) " " (get AccB 'balance)) )
(bye)
