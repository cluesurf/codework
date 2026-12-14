(defclass BankAccount []
  (defn __init__ [self owner balance]
    (setv self.owner owner
          self.balance balance))

  (defn deposit [self amount]
    (+= self.balance amount)
    self.balance))

(setv alice (BankAccount "Alice" 100))
(setv bob (BankAccount "Bob" 20))

(print (.deposit alice 50)) ; => 150
(print bob.balance)         ; => 20
